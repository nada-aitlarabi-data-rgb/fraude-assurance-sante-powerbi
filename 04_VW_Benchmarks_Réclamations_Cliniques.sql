CREATE OR ALTER VIEW dbo.VW_Benchmarks_Réclamations_Cliniques
as
select
Provider_Specialty,
Procedure_Code,
Diagnosis_Code, 
Visit_Type, 
Chronic_Condition_Flag ,
count (*) as NB_Réclamation ,
min (cast (Claim_Amount as DECIMAL (18,2))) as Min_Prix_Réclamation ,
AVG (cast (Claim_Amount as DECIMAL (18,2))) as AVG_Prix_Réclamation,
max(cast (Claim_Amount as DECIMAL (18,2))) as MAX_Prix_Réclamation,
min(cast(Length_of_Stay as INT)) as Min_Jours,
avg(cast(Length_of_Stay as FLOAT)) as AVG_Jours,
max(cast(Length_of_Stay as INT)) as Max_Jours
from healthcare_fraud_detection 
group by
Provider_Specialty,
Procedure_Code,
Diagnosis_Code,
Visit_Type,
Chronic_Condition_Flag ;