lff  - Filter results returned by lf or lfi
-----------------------------------

### General Usages
Notice that `lff` is a supplementary command for `lf` or `lfi`

Motivation of `lff` is same as `lfs`.

Unlike `lfs` that lets you select a particular path with index, `lff` will let you do that by filtering with **basic regular expression**

1. **lff**  
  - Will list all the paths returned by previous call of `lf` or `lfi` 
1. **lff [pattern]**  
  - Will select one or more paths matching [pattern] from the paths found by previous call of `lf` or `lfi`
  - [pattern] is *basic regular expression* used by *grep* command by default.
1. **lff [pattern] +**  
  - Same as `lff [pattern]` except that the filtered paths will be copied to the system clipboard
  - This means this command needs a clipboard command line utility on your system
  - Refer to [this](lfs) for more details   
1. lff --help
  - Will show help message

**[ NOTE ] This command shares basic functionalities with [lfs](lfs); Refer to that command for information not described here**

### Examples

    $ lf --

    files/empty.txt
    files/folder 0/empty.txt
    files/folder 0/folder 2/empty.txt
    files/folder 0/foo.txt
    files/folder 1/bar.txt

    $lff

    files/empty.txt
    files/folder 0/empty.txt
    files/folder 0/folder 2/empty.txt
    files/folder 0/foo.txt
    files/folder 1/bar.txt

    $ lff empty

    files/empty.txt
    files/folder 0/empty.txt
    files/folder 0/folder 2/empty.txt

    $ lff bar +

    files/folder 1/bar.txt ## Now this path has been copied to the system clipboard...

