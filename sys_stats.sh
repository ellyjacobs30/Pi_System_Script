#!/bin/bash

#************************************#
#******* OUTPUT SYSTEM STATS ********#
#************************************#

# Make a directory called System_Stats and change directories to that directory
# Try to make the output for each file look as neat and organized as you can.
echo "MAKING AND CHANGING DIRECTORY"
mkdir System_Stats
cd System_Stats

# Output the following information to a file called kernel
echo "KERNAL INFORMATION"
    # 1. Kernel Name
    uname -s >> kernel
    # 2. Kernel Release
    uname -r >> kernel
    # 3. Kernel Version
    uname -v >> kernel
    # 4. The operating system
    uname -o >> kernel


# Output the following information to a file called network
echo "NETWORK INFORMATION"
    # 1. Do not print any serial numbers or sensitive information related to the system
    sudo lshw -short -html -class network -sanitize >> network
    # 2. All network interfaces
    
    
    
# Output the following information to a file called disk.html
echo "HTML DISK INFORMATION"
    # 1. All disks
    sudo lshw -short -class disk -class storage >> disk.html
    # 2. The output should include html tags, i.e. <html></html>


# Output the following information to a file called cpu
   lscpu | head -n 5
   lscpu | tail -n 12
    # 1. The first five lines of the command lscpu
    # 2. The last 12 lines of the command lscpu
    

# Output the following information to a file called block_dev
lsblk -o NAME,SIZE,TYPE > block_dev
    # 1. Only the name, size, and type of the block devices
    # 2. The output should use ascii characters for any tree formatting
    
    
# Output the following information to a file called sata
lsscsi -s 
sudo hdparm sata
    # 1. Any Sata devices connected to the machine along with human readable sizes of the devices
    # 2. More specific information about each device that is connected to the machine
    
