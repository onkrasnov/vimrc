" Description: Optimized for C/C++ development, but useful also for other things.
"

" set UTF-8 encoding
set enc=utf-8
set fenc=utf-8
set termencoding=utf-8
" disable vi compatibility (emulation of old bugs)
set nocompatible
" use indentation of previous line
set autoindent
" use intelligent indentation for C
set smartindent
" configure tabwidth and insert spaces instead of tabs
set tabstop=4        " tab width spaces
set shiftwidth=4     " indent also with NUM spaces
" set noexpandtab        "no expand tabs to spaces
" wrap lines at 120 chars. 80 is somewaht antiquated with nowadays displays.
set textwidth=120
" turn syntax highlighting on
set t_Co=256
syntax on
" colorscheme wombat256
" turn line numbers on
set number
" highlight matching braces
set showmatch
" intelligent comments
set comments=sl:/*,mb:\ *,elx:\ */
" set visible for eol and tabs
set nolist
set listchars=eol:$,tab:>-,space:_


filetype plugin on
syntax on
set nu
nmap <C-S> :GtagsCursor<CR>
nmap vimrc :e ~/.vimrc<CR>
nmap <F5> :call CurtineIncSw()<CR>
nnoremap <F2> :grep -IR <C-R><C-W> *<CR>
nnoremap <F7> :make<CR>
nmap <C-n> :cn<CR>
nmap <C-p> :cp<CR>

set path+=./lib/**
set path+=./module/**
set path+=./include/**

" Plugin section 
" How to:
" Put plug description between begin, end.
" Commands
" :PlugInstall to install the plugins
" :PlugUpdate to install or update the plugins
" :PlugDiff to review the changes from the last update
" :PlugClean to remove plugins no longer in the list
"
call plug#begin()
" switch c -> h
Plug 'ericcurtin/CurtineIncSw.vim' 
" vim path/to/file.ext:12:3 in the shell to open file.ext on line 12 at column 3
Plug 'wsdjeg/vim-fetch/plugin/fetch.vim'
" open a file:lineopen a file:line
" Plug 'bogado/file-line.vim'
Plug 'madox2/vim-ai'

call plug#end()
"let g:vim_ai_token_file_path = '~/.config/openai.token'
let g:vim_ai_token_file_path = '/home/okrasnov/.config/openrouter.token'
"let g:openai_base_url = 'https://api.groq.com/openai/v1'
"let g:llm_agent_model = 'qwen/qwen3.5-35b-a3b'
"let g:llm_agent_model = 'meta-llama/llama-3-8b-instruct'
"let g:llm_agent_model = 'deepseek/deepseek-v3.2'
"let g:llm_agent_model = 'llama-3.3-70b-versatile'
let g:vim_ai_chat = {
\  "options": {
\    "endpoint_url": "https://openrouter.ai/api/v1/chat/completions",
\    "model": "meta-llama/llama-3.3-70b-instruct",
\  },
\}
let g:vim_ai_complete = {
\  "options": {
\    "endpoint_url": "https://openrouter.ai/api/v1/chat/completions",
\    "model": "meta-llama/llama-3.3-70b-instruct",
\  },
\}
let g:vim_ai_edit = {
\  "options": {
\    "endpoint_url": "https://openrouter.ai/api/v1/chat/completions",
\    "model": "meta-llama/llama-3.3-70b-instruct",
\  },
\}
"let g:vim_ai_chat = {
"\ "options": {
"\  "endpoint_url": "https://openrouter.ai/api/v1/chat/completions",
"\  "model": "meta-llama/llama-3.3-70b-instruct",
"\ },
"}
"\  "headers": {
"\    "HTTP-Referer": "https://localhost",
"\    "X-Title": "vim-ai"
"\  }
"\}
" GNU Global serch result navigation:
":cn
"go to the next entry.
"
":cp
"go to the previous entry.
"
":ccN
"go to the N’th entry.
"
":cl
