export PATH="${ASDF_DATA_DIR:-$HOME/.asdf}/shims:$PATH"
#
# append completions to fpath
fpath=(${ASDF_DATA_DIR:-$HOME/.asdf}/completions $fpath)
