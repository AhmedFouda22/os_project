#!/bin/bash

# Safe test area only
DIR=~/os_project/subproject1/perm_area
mkdir -p "$DIR"
cd "$DIR" || exit 1

echo "hello" > test_file.txt
mkdir -p test_dir

echo "  Default permissions  "
ls -l test_file.txt
ls -ld test_dir

echo "  chmod 600 (owner rw only) "
chmod 600 test_file.txt
ls -l test_file.txt

echo "  chmod 755 (owner rwx, others r-x)  "
chmod 755 test_dir
ls -ld test_dir

echo "  chmod symbolic: add execute for owner "
chmod u+x test_file.txt
ls -l test_file.txt

echo "  User and group info  "
whoami
id
groups

Echo "- User entry in /etc/passwd -"
getent passwd "$USER"

echo "-Members of the sudo group -"
getent group sudo

echo "- Admin commands (not run, need sudo) -"
echo "sudo useradd testuser   : create a user"
echo "sudo groupadd testgroup : create a group"
echo "sudo usermod -aG testgroup testuser : add user to group"
echo "sudo userdel testuser   : delete a user"
