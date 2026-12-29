create or alter view dbo.VW_Réclamation_Fuite_Finannciere as 
SELECT
Claim_ID,
Claim_Amount,
Approved_Amount,
Claim_Status,
CASE
WHEN Claim_Status = 'Approved' 
then Claim_Amount - Approved_Amount
else 0 end as Fuite_Financiere_Approuvée,
case 
when Claim_Status = 'Rejected' 
then  Claim_Amount - Approved_Amount 
else 0 end as Fuite_Rejete,
case 
when Claim_Status = 'Pending' 
then Claim_Amount - Approved_Amount 
else 0 end as Fuite_En_Attente,
Is_Fraud
from healthcare_fraud_detection

