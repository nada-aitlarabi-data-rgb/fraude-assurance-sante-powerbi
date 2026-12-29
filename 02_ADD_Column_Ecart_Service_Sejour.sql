alter table dbo.healthcare_fraud_detection
add Ecart_Service_Sejour int;
go
update dbo.healthcare_fraud_detection
set
Ecart_Service_Sejour =CAST (Days_Between_Service_and_Claim as int ) -  cast (Length_of_Stay as int) ;


