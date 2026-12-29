
update h  
set h.Provider_Specialty=r.Specialite_Medecin
from healthcare_fraud_detection as h 
INNER Join dbo.VW_Dim_Medecin as r
on h.Provider_ID=r.ID_Medecin
where h.Provider_Specialty is null;