return {
    name = "TypeScript Workflow",
    params = {
        mode = {
            type = "enum",
            choices = { "check", "build" },
            desc = "Select build strategy",
        },
    },
    -- Workflow:
    -- 1. Overseer reads 'params' and generates an input form.
    -- 2. User selects values (e.g., mode="check").
    -- 3. Overseer calls builder(params) with the selected values.
    -- 4. Builder returns { cmd, args } which Overseer executes.
    builder = function(params)
        -- Find the project root by locating package.json
        local manifest_path = vim.fn.findfile("package.json", ".;")
        if manifest_path == "" then
            return nil
        end

        ---@cast manifest_path string
        local project_root = vim.fn.fnamemodify(manifest_path, ":h")

        local cmd = {}
        ---@type string[]
        local args = {}

        if params.mode == "check" then
            -- Type-check only, do not emit files
            cmd = { "npx" }
            args = { "tsc", "--noEmit" }
        elseif params.mode == "build" then
            -- Run the 'build' script from package.json
            cmd = { "npm" }
            args = { "run", "build" }
        end

        return {
            cmd = cmd,
            args = args,
            cwd = project_root,
            components = { { "on_output_quickfix", open = true } },
        }
    end,
    condition = {
        filetype = { "typescript", "typescriptreact", "javascript" },
    },
}
