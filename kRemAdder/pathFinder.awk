# Author: Pavlo Nykolyn
# a simple awk script that analyzes the value of the PATH environment variable by looking
# for a given path which the caller HAS TO indicate through the needle variable
# the matched path is printed back to stdout
{ for (i = 0; i < NF; i++) { if (match($i, "^" needle "$") && RLENGTH != 0) { print $i } } }