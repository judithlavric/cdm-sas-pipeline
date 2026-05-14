/* Step 1: Import clinical data */
PROC IMPORT 
    DATAFILE="/home/u64519288/luad_mskcc_2020_clinical_data.tsv"
    OUT=patients
    DBMS=TAB
    REPLACE;
    GETNAMES=YES;
RUN;
/* Step 2: Basic statistics */
PROC FREQ DATA=patients;
    TABLES "Overall Survival Status"n "Pathologic Stage"n "Sex"n;
RUN;
/* Step 3: Mean age by sex */
PROC MEANS DATA=patients MEAN STD MIN MAX;
    CLASS "Sex"n;
    VAR "Age At Surgery"n;
RUN;
/* Step 4: Missing data check */
PROC MEANS DATA=patients NMISS;
    VAR "CT Size"n "Standardized uptake values "n 
        "FEV1"n "Mutation Count"n;
RUN;