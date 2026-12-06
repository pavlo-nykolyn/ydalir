# Author: Pavlo Nykolyn
# a simple script that can be used to either add or remove Linux kernel command line options to
# /etc/default/grub
# (for now, only GRUB_CMDLINE_LINUX is affected)
# the first argument shall always be either of the following two tokens (which are self-explanatory):
# 1) add
# 2) remove
# the remaining arguments are kernel options;
# the GRUB configuration file gets regenerated too

impress ()
{
   # a simple logging function
   echo "$(date '+%d-%m-%Y %H:%M:%S')=${1}=${2}"
}

path="/etc/default/grub"

if [ $# -gt 0 ]
then
   # adding /sbin to PATH, if needed
   check="$(echo ${PATH} | awk -v 'FS=:' -v 'needle=/sbin' -f 'pathFinder.awk')"
   if [ -z "${check}" ]
   then
      PATH="${PATH}:/sbin"
   fi
   # adding /usr/sbin to PATH, if needed
   check="$(echo ${PATH} | awk -v 'FS=:' -v 'needle=/usr/sbin' -f 'pathFinder.awk')"
   if [ -z "${check}" ]
   then
      PATH="${PATH}:/usr/sbin"
   fi
   impress 'INF' "PATH is ${PATH}"
   # which action is to be performed?
   add="$(echo "${1}" | sed -n '/add/p')"
   remove="$(echo "${1}" | sed -n '/remove/p')"
   if [ -n "${add}" ]
   then
      # adding options
      shift
      for option in "$@"
      do
         sed --in-place "s/GRUB_CMDLINE_LINUX=\"\(.*\)\"/GRUB_CMDLINE_LINUX=\"\1 ${option}\"/g" "${path}"
      done
      grub-mkconfig --output /boot/grub/grub.cfg
   elif [ -n "${remove}" ]
   then
      # removing options
      # quiet is the sole kernel option configured on my linux box
      sed --in-place "s/GRUB_CMDLINE_LINUX=\".*\"/GRUB_CMDLINE_LINUX=\"\"/g" "${path}"
      grub-mkconfig --output /boot/grub/grub.cfg
   else
      impress 'ERR' 'either add or remove are supported as actions'
   fi
fi