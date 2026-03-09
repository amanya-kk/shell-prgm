read -p "Enter the directory path:" dir
if [ ! -d "$dir" ];then
echo "directory $dir does not exist."
break
fi
echo "Directory listing for $dir:"
ls -l "$dir"
