-- --------------------------------------------------------------------------
-- Entry Point
-- Order matters: 'config.basics' must be loaded first as it defines
-- 'mapleader', which is required for lazy.nvim to register mappings correctly.
-- --------------------------------------------------------------------------

require("config.basics")
require("config.lazy")
