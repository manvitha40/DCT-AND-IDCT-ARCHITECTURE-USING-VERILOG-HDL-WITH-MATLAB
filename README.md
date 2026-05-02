# DCT and IDCT Architecture Using Verilog HDL with MATLAB

## Overview
This project implements the **Discrete Cosine Transform (DCT)** and **Inverse Discrete Cosine Transform (IDCT)** architecture using **Verilog HDL** and **MATLAB** for image processing applications.  
The system performs image compression and reconstruction by converting image blocks into frequency components using DCT and then recovering the original image using IDCT.

This project is useful in applications such as:

- Image Compression
- JPEG Encoding/Decoding
- Digital Signal Processing
- FPGA-Based Image Processing
- VLSI Architecture Design

The project combines:
- **MATLAB** for preprocessing and simulation
- **Verilog HDL** for hardware design and implementation
- **Python** for image reconstruction and verification

Project workflow and reconstruction scripts are included in the uploaded files. :contentReference[oaicite:0]{index=0} :contentReference[oaicite:1]{index=1}

---

## Features
- 8x8 Block-based DCT Transformation
- 8x8 Block-based IDCT Reconstruction
- Verilog HDL implementation for hardware realization
- MATLAB integration for simulation and testing
- Image-to-text conversion for pixel processing
- Reconstructed image generation using Python
- Suitable for FPGA/ASIC implementation

---

## Technologies Used
- **Verilog HDL**
- **MATLAB**
- **Python**
- **NumPy**
- **Pillow (PIL)**

---

## Project Files

### Verilog Files
- `final_dct_process.v` → Main DCT processing module
- `final_idct_process.v` → Main IDCT processing module
- `d1_dct_process_final.v` → DCT design block
- `d1_idct_process_final.v` → IDCT design block
- `dct_final_test.v` → Testbench for DCT verification

### MATLAB Files
- `TOP_DCT_IDCT.m` → Top-level MATLAB script
- `MAIN.p` → Main MATLAB execution file

### Python Files
- `img.py` → Image reconstruction script from output text data

### Text Files
- `image_text.txt` → Image pixel values in text format
- `reimg.txt` → Reconstructed image pixel output

### Input Image
- `TEST_IMAGE (1).tif` → Input grayscale test image

---

## Project Workflow

1. Input image is loaded in MATLAB
2. Image is divided into **8x8 blocks**
3. Each block is converted into pixel text data
4. Verilog DCT module performs frequency transformation
5. Verilog IDCT module reconstructs image data
6. Output pixel values are stored in text files
7. Python script reconstructs the final image
8. Original and reconstructed outputs are compared

---

## How It Works

### DCT (Discrete Cosine Transform)
DCT converts spatial-domain image data into frequency-domain coefficients.  
This helps separate important visual information from redundant data, enabling compression.

### IDCT (Inverse Discrete Cosine Transform)
IDCT converts the frequency-domain coefficients back into image pixels to reconstruct the original image.

---

## Applications
- JPEG Image Compression
- Image Transmission
- Digital Image Processing
- FPGA Image Systems
- VLSI Signal Processing
- Embedded Multimedia Systems

---

## How to Run the Project

### Step 1: MATLAB Execution
Run the MATLAB top file:

```matlab
TOP_DCT_IDCT
Step 2: Verilog Simulation

Simulate the Verilog modules using any simulator such as:

ModelSim
Xilinx Vivado
Cadence
Icarus Verilog

Run:

DCT module
IDCT module
Testbench verification
Step 3: Python Reconstruction

Run the Python script:

python img.py

This reconstructs the processed image from output text values.
The reconstruction logic and image generation are handled in the Python script.

Output

The project produces:

DCT transformed coefficients
IDCT reconstructed values
Reconstructed image output
Verification of image restoration quality
Conclusion

This project demonstrates the hardware implementation of DCT and IDCT architecture using Verilog HDL with MATLAB for efficient image processing.
It shows how image compression and reconstruction can be implemented using a combination of software simulation and hardware design.

The design is efficient, modular, and suitable for real-time image processing applications in FPGA and VLSI systems.

Future Scope
FPGA implementation
Real-time video compression
JPEG encoder integration
High-speed pipelined DCT architecture
ASIC implementation for multimedia chips
Author

Pamulapati Sai Mnavitha
B.Tech / Engineering Project
Department of Electronics and Communication / CSE
College Name

License

This project is for academic and educational purposes only.
