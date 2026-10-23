return {
    name = "CMake Workflow",
    params = {
        mode = {
            type = "enum",
            choices = { "c", "b", "cb" },
            desc = "Build strategies: c=Configure, b=Build, cb=Conan Build",
        },
        build_type = {
            type = "enum",
            choices = { "Debug", "Release", "RelWithDebInfo" },
            default = "Debug",
            desc = "CMake build type",
        },
    },
    -- Workflow:
    -- 1. Overseer reads 'params' and generates an input form.
    -- 2. User selects values (e.g., mode="Conan build", build_type="Release").
    -- 3. Overseer calls builder(params) with the selected values.
    -- 4. Builder returns { cmd, args } which Overseer executes.
    builder = function(params)
        local mode_map = {
            ["c"] = "configure",
            ["b"] = "build",
            ["cb"] = "conan build",
        }
        local action = mode_map[params.mode]

        -- Find the project root by locating CMakeLists.txt
        local cmake_file = vim.fn.findfile("CMakeLists.txt", ".;")
        if cmake_file == "" then
            return nil
        end

        ---@cast cmake_file string
        local project_root = vim.fn.fnamemodify(cmake_file, ":h")

        local cmd = {}
        local args = {}

        if action == "configure" then
            -- Standard Cmake configuration
            cmd = { "cmake" }
            args = {
                "-S",
                ".", -- current dir (relative to cwd)
                "-B",
                "build",
                "-DCMAKE_BUILD_TYPE=" .. params.build_type,
            }
        elseif action == "build" then
            -- Incremental build (compile what has changed)
            cmd = { "cmake" }
            args = { "--build", "build", "--parallel" }
        elseif action == "conan build" then
            -- Requires 'conanfile.txt' or 'conanfile.py' in the project root.
            -- Note: C++23 is set for both Conan (ABI-compatible libs)
            -- and CMake (compilation). Consistency is required for linking.
            -- Env Setup (example for legacy/stable Python):
            --   pyenv install 3.12 && pyenv local 3.12
            --   python3.12 -m venv .venv && source .venv/bin/activate
            --   pip install --upgrade pip
            --   pip install conan
            -- Chain: Conan install -> CMake configure -> CMake build
            cmd = { "/bin/bash", "-c" }
            local conan_cmd = string.format(
                "mkdir -p build && "
                    .. "if [ ! -f ~/.conan2/profiles/default ]; then conan profile detect; fi && "
                    .. "conan install . --build=missing --output-folder=build "
                    .. "-s build_type=%s -s compiler.cppstd=23 -s compiler.libcxx=libstdc++11 && "
                    .. "cmake -S . -B build -DCMAKE_TOOLCHAIN_FILE=build/conan_toolchain.cmake -DCMAKE_BUILD_TYPE=%s && "
                    .. "cmake --build build --parallel", -- -j$(nproc)
                params.build_type,
                params.build_type
            )
            args = { conan_cmd }
        end

        return {
            cmd = cmd,
            args = args,
            cwd = project_root,
            components = { { "on_output_quickfix", open = true } },
        }
    end,
    condition = {
        filetype = { "cpp", "c", "h", "hpp" },
    },
}
