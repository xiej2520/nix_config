-- Detect tabs/spaces and indent width from the file, .editorconfig takes priority
return {
  {
    "nmac427/guess-indent.nvim",
    event = "BufReadPre",
    opts = {},
  },
}
