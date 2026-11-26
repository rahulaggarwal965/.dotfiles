au BufRead,BufNewFile * if getline(1) =~ '^#!.*uv run --script' | setlocal filetype=python | endif
