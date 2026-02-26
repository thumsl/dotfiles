require('gitsigns').setup{
  current_line_blame = true,  -- Toggle line blame
  current_line_blame_opts = {
    virt_text = true,
    virt_text_pos = 'eol',  -- Display at end of the line
    delay = 1000,           -- Delay blame message (in ms)
  },
}
