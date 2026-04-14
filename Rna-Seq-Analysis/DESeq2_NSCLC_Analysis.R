# Title: Differential Gene Expression Analysis for NSCLC Resistance
# Author: Maimoona Ali
# Description: Identifying signatures associated with TKI resistance in Lung Cancer

# 1. Load Required Libraries
library(DESeq2)
library(ggplot2)
library(pheatmap)

# 2. Load Data
# counts_data: Matrix of raw counts (rows=genes, cols=samples)
# col_data: Metadata describing samples (e.g., 'Condition': Sensitive vs Resistant)
counts <- read.table("counts_matrix.txt", header=TRUE, row.names=1)
metadata <- read.csv("metadata.csv", row.names=1)

# Ensure sample names match between metadata and counts
all(rownames(metadata) == colnames(counts))

# 3. Construct DESeqDataSet Object
dds <- DESeqDataSetFromMatrix(countData = counts,
                              colData = metadata,
                              design = ~ Condition)

# 4. Pre-filtering
# Remove low-count genes to improve statistical power
keep <- rowSums(counts(dds)) >= 10
dds <- dds[keep,]

# 5. Run Differential Expression Analysis
dds <- DESeq(dds)
res <- results(dds, contrast=c("Condition", "Resistant", "Sensitive"))

# 6. Extract Results for Key Lung Cancer Genes
# Highlighting genes relevant to the Ekman/Hydbring lab focus
key_genes <- c("EGFR", "KRAS", "TP53", "MET", "ERBB2")
res_key <- res[rownames(res) %in% key_genes, ]
print("Results for targeted NSCLC pathways:")
print(res_key)

# 7. Visualization: Volcano Plot
# This helps identify the most significantly up/down regulated genes
plot_volcano <- function(res) {
  res_df <- as.data.frame(res)
  res_df$significant <- ifelse(res_df$padj < 0.05 & abs(res_df$log2FoldChange) > 1, "Significant", "Non-Significant")
  
  ggplot(res_df, aes(x=log2FoldChange, y=-log10(padj), color=significant)) +
    geom_point(alpha=0.4) +
    theme_minimal() +
    scale_color_manual(values=c("grey", "red")) +
    labs(title="Volcano Plot: Resistant vs Sensitive NSCLC",
         x="log2 Fold Change", y="-log10 Adjusted P-value")
}

# 8. Save Output
write.csv(as.data.frame(res), "NSCLC_Full_DGE_Results.csv")
