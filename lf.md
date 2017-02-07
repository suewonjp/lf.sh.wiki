lf  - Quickly type and search files
-----------------------------------
lfi - Same as `lf` except that case insensitive matching is performed
-----------------------------------

### General Usages
1. **lf [ file pattern ]**
  - Will search every file matching the given [file pattern] through the current working directory
  - e.g) `lf .txt`
1. **lf [ base dir ] [ (optional) intermediate patterns ... ] [ file pattern ]**
  - Will search every file matching the given [file pattern] through the given [base dir]
  - ***IMPORTANT! : [base dir] should be a complete path name, not a partial matching pattern***
  - Thus, if [base dir] doesn't exist, the search will fail
  - e.g) `lf doc .pdf`
  - e.g) `lf src web home*.js`
  - e.g) `lf ~/bin .sh`
  - e.g) `lf /usr/local share .txt`
1. lf --help
  - Will show help message

### Special Notations
- `--` Notation
  - Denotes arbitrary files
  - `lf` requires [file pattern] to be specified as its last parameter
  - But sometimes you have no clue about patterns of target files
  - Or you may want to list all files involved with certain directory patterns
  - In these cases, you can use `--` to denote any arbitrary file;
  - e.g) `lf . src main --` 
- `+` Notation
  - Directs `lf` to list the output as absolute path 
  - e.g) `lf + doc .pdf`
     - Will recursively search .pdf files through current working directory so that matching files should contain the pattern `*doc*.pdf`;
     - The output results will be absolute path
  - e.g) `lf +doc .pdf`
  Will also search dot folders (such as .git, .svn, etc) right under the current working directory
     - Will recursively search .pdf files through *$PWD/doc* directory
     - The output results will be absolute path
- `.+` Notation
  - Will also search **dot folders** right under the current working directory (such as .git, .svn, etc)
  - By default, `lf` will exclude these dot folders from its search
- `+.+` Notation
  - Same as `.+` except that the output results will be absolute path

### Quirks
- Avoid using asterisk (\*) as a whole word like `lf doc work *`
  - This won't work and may produce unexpected results
  - Most shells including Bash will execute [pathname expansion](http://wiki.bash-hackers.org/syntax/expansion/globs) when they see wildcards such as \* and if \* is used alone (which is most greedy), it will be expanded every path name under the current working directory
  - This behavior is based on POXIS specification and there is little _lf.sh_ can do about it
  - Though, **concatenating \* to other patterns will be OK** like `lf doc work important*.pdf`
  - However, even in this case, a space is preferable to \*
      - e.g) `lf doc work important .pdf` is equivalent to `lf doc work important*.pdf`
  - If your intention is to denote arbitrary files, then use **--** notation instead:
     - `lf doc work *`  => BAD (X)
     - `lf doc work --` => GOOD (O)
- Be careful when [base dir] is an absolute path, because the search will highly likely take forever
  - Avoid the following usages:
     - `lf ~ bin .sh`  => BAD (X)
     - `lf / usr local bin --`  => BAD (X)
  - Specify a more concrete base directory as follows:
     - `lf ~/bin .sh` => GOOD (O)
     - `lf /usr/local bin --` => GOOD (O)

### Tips
- Using `/` to denote folder patterns may help
  - Consider `lf doc today important .pdf`; This may match all of the following files:
     - doc/work/today-important-work.pdf ( `today` matching a file name)
     - doc/today/important-task.pdf      ( `today` matching a folder name)
  - If you want to match `today` as an intermediate folder name, then use `lf doc today/ important .pdf`
- When you want to get only a single path from multiple paths returned from `lf` or `lfi`, then use [lfs](lfs) or [lff](lff) 
  - Remember that these commands have a feature of copying the obtained path to the system clipboard so that you can easily use the path for other applications
  - See [lfs](lfs) or [lff](lff) for more details
- When you want to grep text using syntax of `lf`, then use [g or gi](g)
  - e.g) `g [Jj]ava . e-book .pdf`


