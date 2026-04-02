import os

tools_to_wrap = ['lzss', 'blz', 'huffman', 'lze', 'lzx', 'rle']
tools_dir = os.path.join(os.getcwd(), '_tools')

wrapper_content = """#!/bin/bash
if [ "$#" -eq 2 ]; then
    {dir}/{tool}_bin "$1" "$2" "$2.tmp"
    if [ -f "$2.tmp" ]; then
        mv -f "$2.tmp" "$2"
    fi
else
    {dir}/{tool}_bin "$@"
fi
"""

for tool in tools_to_wrap:
    tool_path = os.path.join(tools_dir, tool)
    bin_path = os.path.join(tools_dir, tool + "_bin")
    
    # Rename binary if it exists and is not already renamed
    if os.path.exists(tool_path) and not os.path.islink(tool_path):
        with open(tool_path, 'rb') as f:
            header = f.read(4)
        if header.startswith(b'\x7fELF'):  # It's a binary
            os.rename(tool_path, bin_path)
            
    # Write wrapper script
    with open(tool_path, 'w') as f:
        f.write(wrapper_content.format(dir=tools_dir, tool=tool))
    
    os.chmod(tool_path, 0o755)
