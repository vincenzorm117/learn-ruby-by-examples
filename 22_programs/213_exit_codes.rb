# 213: Exit codes
#
# Every program ends with a number for whoever ran it: 0 means success, and
# anything else means failure. `exit` ends the program with a code, and
# `abort` prints a message to standard error and exits with 1. An error
# nobody rescues also exits with 1. `at_exit` runs code just before the end.
#
# This program fails on purpose when given "fail".
#
# Run: ./run 213 ; echo "exit code: $?"
# And: ./run 213 fail ; echo "exit code: $?"

at_exit { puts "(at_exit: cleaning up)" }

def check_disk = ARGV.first != "fail"

abort "disk check failed" unless check_disk

puts "all good"
exit 0 # the default anyway; exit(false) would mean exit 1

# TRY IT: add `exit 3` before the puts, and check what $? says.
