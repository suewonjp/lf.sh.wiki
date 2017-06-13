### :heavy_check_mark: Overriding command names

You can change command names by setting the following environment variables.

Notice that you should set the variables before you run `source lf.sh` or `. lf.sh` shell commands.  
e.g)

        _LIST_FILE_CMD=listfile ### Use this instead of `lf`

        ### ... some commands ...

        source /path/to/lf.sh


- `_LIST_FILE_CMD`
   - Command name for `lf`
- `_LIST_FILE_IGNORECASE_CMD`
   - Command name for `lfi`
- `_LIST_FILE_SELECT_CMD`
   - Command name for `lfs`
- `_LIST_FILE_FILTER_CMD`
   - Command name for `lff`
- `_LIST_FILE_GREP_CMD`
   - Command name for `g`
- `_LIST_FILE_GREP_IGNORECASE_CMD`
   - Command name for `gi`

### :heavy_check_mark: Specifying folder names to ignore by default

Set `_LIST_FILE_DIRS_IGNORE` variable like so:

        _LIST_FILE_DIRS_IGNORE=.git:.svn:.hg:.vim

Refer to [this](lf#heavy_check_mark-_list_file_dirs_ignore-variable) for more detail about `_LIST_FILE_DIRS_IGNORE` variable.

### :heavy_check_mark: Using your favorite text search command instead of `grep` when running [g or gi](g) command

Set `_LIST_FILE_GREP_TOOL` variable like so:

        export _LIST_FILE_GREP_TOOL=egrep

Refer to [this](g#heavy_check_mark-using-a-different-command-other-than-grep-with-_list_file_grep_tool) for more detail about `_LIST_FILE_GREP_TOOL` variable.

### :heavy_check_mark: Configuring grepping behavior when running [g or gi](g) command

Set `_LIST_FILE_GREP_OPTIONS` variable like so:


        $ _LIST_FILE_GREP_OPTIONS="-nE"

Refer to [this](g#heavy_check_mark-overriding-behavior-of-g-using-_list_file_grep_options) for more detail about `_LIST_FILE_GREP_OPTIONS` variable.

