import numpy as np
from PIL import Image

data = np.loadtxt(r"C:\Users\arjun\OneDrive - SRM University, AP - Amaravathi\Desktop\5th Sem\COA\lab\DCT AND IDCT ARCHITECTURE USING VERILOG HDL WITH MATLAB\Code\reimg.txt")
rows, cols = 256, 256
block = 8
num_blocks = (rows//block, cols//block)

def reconstruct(order, transpose_block=False):
    img = np.zeros((rows, cols))
    idx = 0
    
    for br, bc in order:   # order = list of (block_row, block_col)
        block_data = data[idx:idx+64].reshape((8,8))
        idx += 64
        
        if transpose_block:
            block_data = block_data.T
        
        r = br * 8
        c = bc * 8
        img[r:r+8, c:c+8] = block_data

    return img

# Generate all orders
rbs, cbs = num_blocks
orders = []

# 1. row-major
orders.append([(r,c) for r in range(rbs) for c in range(cbs)])

# 2. column-major
orders.append([(r,c) for c in range(cbs) for r in range(rbs)])

# 3. row-major reversed
orders.append([(r,c) for r in range(rbs) for c in reversed(range(cbs))])

# 4. column-major reversed
orders.append([(r,c) for c in range(cbs) for r in reversed(range(rbs))])

# 5. zigzag
zigzag = []
for s in range(rbs + cbs - 1):
    if s % 2 == 0:
        for r in range(s+1):
            c = s-r
            if r < rbs and c < cbs:
                zigzag.append((r,c))
    else:
        for r in range(s+1):
            c = s-r
            if r < rbs and c < cbs:
                zigzag.insert(0, (r,c))  # reverse direction
orders.append(zigzag)

# Try all 6 orders × transpose yes/no
k = 0
for i, ordlist in enumerate(orders):
    for t in [False, True]:
        img = reconstruct(ordlist, transpose_block=t)
        out = f"recon_{i}_{'T' if t else 'N'}.png"
        Image.fromarray(np.clip(img,0,255).astype(np.uint8)).save(out)
        print("Wrote", out)
