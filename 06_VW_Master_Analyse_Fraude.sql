CREATE VIEW [dbo].[VW_Master_Analyse_Fraude] AS
select 
h.Claim_ID,
h.Approved_Amount,
h.Ecart_Service_Sejour,
h.Claim_Status,
h.Length_of_Stay,
h.Patient_Age,
h.Provider_ID,
h.Claim_Amount,
      h.[Provider_Specialty],
     h.[Procedure_Code],
   h.[Diagnosis_Code],
     h.[Visit_Type],
     h.[Chronic_Condition_Flag],
     b.[NB_Réclamation],
     b.[Min_Prix_Réclamation],
     b.[AVG_Prix_Réclamation],
    b.[MAX_Prix_Réclamation],
    b.[Min_Jours],
    b.[AVG_Jours],
    b.[Max_Jours],
    CASE
        WHEN b.AVG_Prix_Réclamation IS NULL THEN 'No Benchmark'
        WHEN h.Claim_Amount > b.MAX_Prix_Réclamation THEN 'Hors Max'
        WHEN h.Claim_Amount < b.Min_Prix_Réclamation THEN 'Hors Min'
        ELSE 'Dans Plage'
    END AS Statut_Plage_Prix,
      CASE
        WHEN b.AVG_Prix_Réclamation IS NULL THEN 'No Benchmark'
        WHEN h.Claim_Amount > b.AVG_Prix_Réclamation THEN 'Supérieur Moyenne'
        WHEN h.Claim_Amount < b.AVG_Prix_Réclamation THEN 'Inférieur Moyenne'
        ELSE 'Égal Moyenne'
    END AS Statut_Moyenne_Prix,
       CASE
        WHEN b.AVG_Prix_Réclamation IS NULL THEN NULL
        ELSE h.Claim_Amount - b.AVG_Prix_Réclamation
    END AS Ecart_Moyenne_Prix,
    CASE
        WHEN b.AVG_Jours IS NULL THEN 'No Benchmark'
        WHEN h.[Length_of_Stay] > b.Max_Jours THEN 'Hors Max'
        WHEN h.[Length_of_Stay] < b.Min_Jours THEN 'Hors Min'
        ELSE 'Dans Plage'
    END AS Statut_Plage_Jours,

    CASE
        WHEN b.AVG_Jours IS NULL THEN 'No Benchmark'
        WHEN h.[Length_of_Stay] > b.AVG_Jours THEN 'Supérieur Moyenne'
        WHEN h.[Length_of_Stay] < b.AVG_Jours THEN 'Inférieur Moyenne'
        ELSE 'Égal Moyenne'
    END AS Statut_Moyenne_Jours,

    CASE
        WHEN b.AVG_Jours IS NULL THEN NULL
        ELSE h.[Length_of_Stay] - b.AVG_Jours
    END AS Ecart_Moyenne_Jours


      from healthcare_fraud_detection  as h
      left join  [BD_NADA].[dbo].[VW_Benchmarks_Réclamations_Cliniques] as b
    ON h.Provider_Specialty     = b.Provider_Specialty
   AND h.Procedure_Code         = b.Procedure_Code
   AND h.Diagnosis_Code         = b.Diagnosis_Code
   AND h.Visit_Type             = b.Visit_Type
   AND h.Chronic_Condition_Flag = b.Chronic_Condition_Flag;
