#!/bin/bash

# ============================================================================================================
# Resize image pass as argument to be a trello cover: ratio hight:width=1:6
#
# - Usage : ./convert_image_to_banner.sh <argV>
#       ⮡   If needed start by creating the destination folder (set by: DEST_DIR)
#       ⮡   This script take argC argument:
#           ⮡   If <arg[i]> is a file, create a formatted copy of this file in the destination folder
#           ⮡   If <arg[i]> is a folder, for each of its files, create a formatted copy in the dest.folder
#
# - Ex :
#   - DEST_DIR=/home/user/trello_pict
#   - /home/user/f1.jpg
#   - /home/user/f2.png
#   - /home/user/tata/{f3.jpeg, f4.webp}
#   ▶ ./convert_image_to_banner.sh /home/user/f1.png
#       ⮡   create the file /home/user/trello_pict/f1.jpg
#   ▶ ./convert_image_to_banner.sh /home/user/f1.jpg /home/user/f2.png
#       ⮡   create the file /home/user/trello_pict/f1.jpg
#       ⮡   create the file /home/user/trello_pict/f2.jpg
#   ▶ ./convert_image_to_banner.sh /home/user/tata
#       ⮡   create the file /home/user/trello_pict/f3.jpg
#       ⮡   create the file /home/user/trello_pict/f4.jpg
#   ▶ ./convert_image_to_banner.sh /home/user/f1.jpg /home/user/tata /home/user/f2.png
#       ⮡   create the file /home/user/trello_pict/f1.jpg
#       ⮡   create the file /home/user/trello_pict/f3.jpg
#       ⮡   create the file /home/user/trello_pict/f4.jpg
#       ⮡   create the file /home/user/trello_pict/f2.jpg
#
# - TODO :
#   - [ ] Manage name-conflict : if file alwready exist in dest, add a way to diff. files.
# ============================================================================================================
 
# =[ VARIABLES ]==============================================================================================
DEST_DIR="${HOME}/Pictures/Trello/Cover"

# =[ FUNCTIONS ]==============================================================================================
# -[ CONVERT_FILE() ]-----------------------------------------------------------------------------------------
# Convert file to jpg format into destination directory
convert_file()
{
    FILENAME=$(basename ${1})
    echo "   ➣➣➣ ${DEST_DIR}/${FILENAME%.*}.jpg"
    convert "${1}" -gravity center -crop 24:5 +repage "${DEST_DIR}/${FILENAME%.*}.jpg"
}

# -[ CONVERT_EACH_FILE_IN_FOLDER() ]--------------------------------------------------------------------------
# Take a folder as arg, and for each of its file, convert and send to destination directory
convert_each_file_in_folder() { for file in $(ls ${1});do convert_file "${1}/${file}"; done ; }
 
# ============================================================================================================
# MAIN
# ============================================================================================================
# -[ CREATE DESTINATION DIRECTORY IF NOT THERE ]--------------------------------------------------------------
[[ ! -d "${DEST_DIR}" ]] && mkdir -p ${DEST_DIR}
# -[ LOOP THROW ARGS ]----------------------------------------------------------------------------------------

for arg in ${@};do
    echo "From '${arg}':"
    if [[ -d ${arg} ]];then
        convert_each_file_in_folder ${arg}
    elif [[ -f ${arg} ]]; then
        convert_file ${arg}
    else
        echo "'${arg}' is not a file or a folder"
    fi
done
