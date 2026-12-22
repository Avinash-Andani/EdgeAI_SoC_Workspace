import sys

# Read the raw binary file output by objcopy
with open(sys.argv[1], "rb") as f:
    bindata = bytearray(f.read())

# Pad the binary with zeros until its length is a perfect multiple of 4 bytes
while len(bindata) % 4 != 0:
    bindata.append(0)

# Write out as 32-bit hex words
with open(sys.argv[2], "w") as f:
    for i in range(0, len(bindata), 4):
        word = bindata[i:i+4]
        # RISC-V is Little-Endian: Reverse the bytes before writing to hex
        hex_str = f"{word[3]:02x}{word[2]:02x}{word[1]:02x}{word[0]:02x}"
        f.write(hex_str + "\n")