# Transcriptomic Profiling of NSCLC Resistance Mechanisms

### 🧬 Project Context
This pipeline was developed to identify differential gene expression (DGE) and miRNA-gene networks in Non-Small Cell Lung Cancer (NSCLC). Specifically, it investigates signatures associated with resistance to EGFR Tyrosine Kinase Inhibitors (TKIs).

### 🛠 Tools & Workflow
The analysis follows a standard best-practice pipeline implemented via the **Galaxy Project** and **R**:
1. **Quality Control:** Raw read assessment using `FastQC` and `MultiQC`.
2. **Alignment:** Mapping reads to the human reference genome (hg38) using `HISAT2`.
3. **Quantification:** Feature counting via `featureCounts`.
4. **Differential Expression:** Statistical analysis using `DESeq2` (R-based).
5. **Functional Annotation:** Gene Ontology (GO) and KEGG pathway enrichment.

### 📊 Key Focus: EGFR & KRAS Pathways
The pipeline specifically extracts and visualizes expression data for a subset of genes—including **EGFR, KRAS, and TP53**—to correlate with miRNA inhibitory screening data.

### 🧪 Data Sources
Validated against public datasets from **The Cancer Genome Atlas (TCGA)** and **Gene Expression Omnibus (GEO)**.
