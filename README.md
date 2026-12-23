# Alzheimers Multiomics Analysis

## Setup

> [!NOTE]
> You must have [Miniforge](https://github.com/conda-forge/miniforge) installed on your system.
> Windows systems must use [WSL (Ubuntu)](https://learn.microsoft.com/en-us/windows/wsl/install), because the packages are not built for native Windows.

```bash
conda env create -f environment.yml
conda activate alzheimers
Rscript -e "IRkernel::installspec(name='alz-r', displayname='R (alzheimers)')"
```

## Structure

```bash
data/raw/{gwas,bulk,scrna}     # original files, never edited
data/processed/                # cleaned or filtered files
notebooks/                     # one notebook per step
results/{gwas,bulk,scrna,ppi}  # figures and tables
```
