--mark the probably factors of the churn customers
SELECT A.customer_id,A.partner,A.married,A.dependents,
B.city,
C.phone_service,C.internet_service,C.online_security,C.online_backup,C.device_protection,
C.premium_tech_support,C.streaming_tv,C.streaming_movies,C.streaming_music,C.internet_type,
D.contract,D.payment_method,
E.offer,
F.churn_category,F.churn_reason
FROM NovPortfolio.dbo.Customer_Info A
LEFT JOIN NovPortfolio.dbo.Location_Data B ON A.customer_id = B.customer_id
LEFT JOIN NovPortfolio.dbo.Online_Services C ON A.customer_id = C.customer_id
LEFT JOIN NovPortfolio.dbo.Payment_Info D ON A.customer_id = D.customer_id
LEFT JOIN NovPortfolio.dbo.Service_Options E ON A.customer_id = E.customer_id
LEFT JOIN NovPortfolio.dbo.Status_Analysis F ON A.customer_id = F.customer_id
WHERE F.customer_status = 'Churned'

--the stayed customers
SELECT A.customer_id,A.partner,A.married,A.dependents,
B.city,
C.phone_service,C.internet_service,C.online_security,C.online_backup,C.device_protection,
C.premium_tech_support,C.streaming_tv,C.streaming_movies,C.streaming_music,C.internet_type,
D.contract,D.payment_method,
E.offer,
F.churn_score,
F.cltv
FROM NovPortfolio.dbo.Customer_Info A
LEFT JOIN NovPortfolio.dbo.Location_Data B ON A.customer_id = B.customer_id
LEFT JOIN NovPortfolio.dbo.Online_Services C ON A.customer_id = C.customer_id
LEFT JOIN NovPortfolio.dbo.Payment_Info D ON A.customer_id = D.customer_id
LEFT JOIN NovPortfolio.dbo.Service_Options E ON A.customer_id = E.customer_id
LEFT JOIN NovPortfolio.dbo.Status_Analysis F ON A.customer_id = F.customer_id
WHERE F.churn_label = 0
