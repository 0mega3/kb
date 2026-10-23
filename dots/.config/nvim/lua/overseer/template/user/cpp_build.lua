return {
    name = "Build C++ (Simple Multi-file)",
    params = {
        -- No default: overseer only shows the form when at least one
        -- param is missing; params with a default are just pre-filled
        optim = {
            type = "enum",
            choices = { "O0", "O1", "O2", "O3", "Ofast" },
            desc = "Optimization level",
        },
        debug = {
            type = "boolean",
            default = false,
            desc = "Include debug info (-g)",
        },
    },
    -- Workflow:
    -- 1. Overseer reads 'params' and generates an input form.
    -- 2. User selects values (e.g., optim="O2", debug=true).
    -- 3. Overseer calls builder(params) with the selected values.
    -- 4. Builder returns { cmd, args } which Overseer executes.
    builder = function(params)
        local filename = vim.fn.fnamemodify(vim.fn.getcwd(), ":t")

        -- Get all .cpp files in the current directory as a list of full paths.
        -- glob(pattern, nosuf, list)
        -- nosuf=false: apply 'wildignore' (exclude *.o, build/, etc.)
        -- list=true: return a table of strings instead of one newline string
        local USE_WILDIGNORE = false
        local RETURN_AS_LIST = true
        local cpp_files = vim.fn.glob("*.cpp", USE_WILDIGNORE, RETURN_AS_LIST)

        if #cpp_files == 0 then
            return nil
        end

        local args = {
            "-std=c++23",
            "-Wall",
            "-Wextra",
            "-pedantic",
            "-" .. params.optim,
        }

        if params.debug then
            table.insert(args, "-g")
        end

        table.insert(args, "-o")
        table.insert(args, filename)

        -- Append each source file to the compiler arguments
        for _, file in ipairs(cpp_files) do
            table.insert(args, file)
        end

        return {
            cmd = { "g++" },
            args = args,
            components = { { "on_output_quickfix", open = true } },
        }
    end,
    condition = {
        filetype = { "cpp" },
    },
}
