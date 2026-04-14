# Computational miRNA-Target Prediction & Modeling

### 🧬 Project Context
Target prediction is the bridge between computational hypothesis and experimental validation. This repository contains the scripts and parameters used to model miRNA-based expression vectors designed to silence oncogenes in lung cancer.

### 💻 Methodologies
* **Sequence Alignment:** Using `BLAST` to identify sequence complementarity between candidate miRNAs and 3' UTR regions of target oncogenes.
* **Thermodynamic Modeling:** Utilizing `RNAhybrid` to calculate the Minimum Free Energy (MFE) of miRNA-target duplexes.
* **Structural Analysis:** Predicting secondary structures to ensure the stability of the designed expression vectors.

### 🎯 Highlight: miR-494-3p Analysis
Includes specific parameters for the analysis of **miR-494-3p** and its interaction with resistance-related transcripts, aligning with translational research goals for **Osimertinib** resistance studies.

### 📂 File Structure
* `/scripts`: Python and Bash scripts for high-throughput sequence processing.
* `/models`: Pharmacophore models and structural predictions.
* `/parameters`: Specific energy thresholds and seed match rules used in the study.
