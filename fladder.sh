# Author: Pavlo Nykolyn
# a simple script that can be used to add Linux kernel command line options to
# /etc/default/grub

path="/etc/default/grub"

if [ $# -gt 0 ]
then
   # which action is to be performed?
   add="$(echo "${1}" | sed -n '/add/p')"
   if [ -n "${add}" ]
   then
      # adding options
      shift
      for option in "$@"
      do
         sed --in-place "s/GRUB_CMDLINE_LINUX=\"\(.*\)\"/GRUB_CMDLINE_LINUX=\"\1 ${option}\"/g" "${path}"
         sed --in-place "s/GRUB_CMDLINE_LINUX_DEFAULT=\"\(.*\)\"/GRUB_CMDLINE_LINUX_DEFAULT=\"\1 ${option}\"/g" "${path}"
      done
   else
      # removing options
      # quiet is the sole kernel option configured on my linux box
      sed --in-place "s/GRUB_CMDLINE_LINUX=\".*\"/GRUB_CMDLINE_LINUX=\"\"/g" "${path}"
      sed --in-place "s/GRUB_CMDLINE_LINUX_DEFAULT=\".*\"/GRUB_CMDLINE_LINUX_DEFAULT=\"quiet\"/g" "${path}"
   fi
fi