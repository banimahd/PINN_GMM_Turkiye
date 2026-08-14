# PINN_GMM_Turkiye

## 📖 How to Use

### Quick Start

1. **Download** the repository folder to your local machine.

2. **Run the Application**: Open MATLAB, navigate to the downloaded folder, and run the `simpleapp.m` file. The graphical user interface will appear.

3. **Single Scenario Analysis**:
   - Enter earthquake parameters directly into the interface (Mw, RJB, VS30, FM).
   - Click the **'Process'** or **'Calculate'** button to compute intensity measures.
   - View the graphical output (PGA, PGV, PSa) displayed in the interface.

4. **Batch Processing (Multiple Scenarios)**:
   - A dedicated button on the **right side** of the interface allows you to analyze multiple scenarios.
   - First, open the **`Input.xlsx`** file located in the folder and enter your desired scenarios (each row represents one scenario).
   - Click the batch processing button and select the Excel file.
   - After processing, the results will be saved automatically in the **`Results.xlsx`** file within the same folder.

### Notes
- All input parameters must be within the valid ranges (see documentation).
- The Excel file must follow the same format as the provided sample.
