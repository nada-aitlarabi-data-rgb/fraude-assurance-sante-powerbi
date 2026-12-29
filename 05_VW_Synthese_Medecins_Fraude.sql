CREATE OR ALTER VIEW dbo.VW_Synthese_Medecins_Fraude
as
select  
Provider_ID as ID_Medecine, 
sum (case
when Claim_Status = 'Approved'
then 1
else 0
end)
as Total_Approuvée_Réclamation,
sum (case 
WHEN Claim_Status = 'Pending' 
then 1
else 0
end)
as Total_En_Attente_Réclamation,
sum (  case
when Claim_Status = 'Rejected'
then 1
else 0
end)
as Total_Rejetee_Réclamation,
sum (cast(Is_Fraud as INT)) as NB_Fraude
from healthcare_fraud_detection
group by Provider_ID 
