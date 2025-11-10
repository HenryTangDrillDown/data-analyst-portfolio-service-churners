--looking for the probably factors of the churn customers
SELECT A.partner,A.married,COUNT(A.customer_id) AS count_customers
FROM NovPortfolio.dbo.Customer_Info A
LEFT JOIN NovPortfolio.dbo.Location_Data B ON A.customer_id = B.customer_id
LEFT JOIN NovPortfolio.dbo.Online_Services C ON A.customer_id = C.customer_id
LEFT JOIN NovPortfolio.dbo.Payment_Info D ON A.customer_id = D.customer_id
LEFT JOIN NovPortfolio.dbo.Service_Options E ON A.customer_id = E.customer_id
LEFT JOIN NovPortfolio.dbo.Status_Analysis F ON A.customer_id = F.customer_id
WHERE F.customer_status = 'Churned'
GROUP BY A.partner,A.married
ORDER BY COUNT(A.customer_id) DESC

SELECT A.dependents,COUNT(A.customer_id) AS count_customers
FROM NovPortfolio.dbo.Customer_Info A
LEFT JOIN NovPortfolio.dbo.Location_Data B ON A.customer_id = B.customer_id
LEFT JOIN NovPortfolio.dbo.Online_Services C ON A.customer_id = C.customer_id
LEFT JOIN NovPortfolio.dbo.Payment_Info D ON A.customer_id = D.customer_id
LEFT JOIN NovPortfolio.dbo.Service_Options E ON A.customer_id = E.customer_id
LEFT JOIN NovPortfolio.dbo.Status_Analysis F ON A.customer_id = F.customer_id
WHERE F.customer_status = 'Churned'
GROUP BY A.dependents
ORDER BY COUNT(A.customer_id) DESC

SELECT A.partner,A.married,A.dependents,COUNT(A.customer_id) AS count_customers
FROM NovPortfolio.dbo.Customer_Info A
LEFT JOIN NovPortfolio.dbo.Location_Data B ON A.customer_id = B.customer_id
LEFT JOIN NovPortfolio.dbo.Online_Services C ON A.customer_id = C.customer_id
LEFT JOIN NovPortfolio.dbo.Payment_Info D ON A.customer_id = D.customer_id
LEFT JOIN NovPortfolio.dbo.Service_Options E ON A.customer_id = E.customer_id
LEFT JOIN NovPortfolio.dbo.Status_Analysis F ON A.customer_id = F.customer_id
WHERE F.customer_status = 'Churned'
GROUP BY A.partner,A.married,A.dependents
ORDER BY COUNT(A.customer_id) DESC

SELECT B.city,COUNT(A.customer_id) AS count_customers
FROM NovPortfolio.dbo.Customer_Info A
LEFT JOIN NovPortfolio.dbo.Location_Data B ON A.customer_id = B.customer_id
LEFT JOIN NovPortfolio.dbo.Online_Services C ON A.customer_id = C.customer_id
LEFT JOIN NovPortfolio.dbo.Payment_Info D ON A.customer_id = D.customer_id
LEFT JOIN NovPortfolio.dbo.Service_Options E ON A.customer_id = E.customer_id
LEFT JOIN NovPortfolio.dbo.Status_Analysis F ON A.customer_id = F.customer_id
WHERE F.customer_status = 'Churned'
GROUP BY B.city
ORDER BY COUNT(A.customer_id) DESC

SELECT C.phone_service,C.internet_service,C.online_security,C.online_backup,C.device_protection,C.premium_tech_support,C.streaming_tv,C.streaming_movies,C.streaming_music,
F.churn_category,F.churn_reason,COUNT(A.customer_id) AS count_customers
FROM NovPortfolio.dbo.Customer_Info A
LEFT JOIN NovPortfolio.dbo.Location_Data B ON A.customer_id = B.customer_id
LEFT JOIN NovPortfolio.dbo.Online_Services C ON A.customer_id = C.customer_id
LEFT JOIN NovPortfolio.dbo.Payment_Info D ON A.customer_id = D.customer_id
LEFT JOIN NovPortfolio.dbo.Service_Options E ON A.customer_id = E.customer_id
LEFT JOIN NovPortfolio.dbo.Status_Analysis F ON A.customer_id = F.customer_id
WHERE F.customer_status = 'Churned'
GROUP BY C.phone_service,C.internet_service,C.online_security,C.online_backup,C.device_protection,C.premium_tech_support,C.streaming_tv,C.streaming_movies,C.streaming_music,
F.churn_category,F.churn_reason
ORDER BY COUNT(A.customer_id) DESC

SELECT C.internet_type,COUNT(A.customer_id) AS count_customers
FROM NovPortfolio.dbo.Customer_Info A
LEFT JOIN NovPortfolio.dbo.Location_Data B ON A.customer_id = B.customer_id
LEFT JOIN NovPortfolio.dbo.Online_Services C ON A.customer_id = C.customer_id
LEFT JOIN NovPortfolio.dbo.Payment_Info D ON A.customer_id = D.customer_id
LEFT JOIN NovPortfolio.dbo.Service_Options E ON A.customer_id = E.customer_id
LEFT JOIN NovPortfolio.dbo.Status_Analysis F ON A.customer_id = F.customer_id
WHERE F.customer_status = 'Churned'
GROUP BY C.internet_type
ORDER BY COUNT(A.customer_id) DESC

SELECT D.contract,COUNT(A.customer_id) AS count_customers
FROM NovPortfolio.dbo.Customer_Info A
LEFT JOIN NovPortfolio.dbo.Location_Data B ON A.customer_id = B.customer_id
LEFT JOIN NovPortfolio.dbo.Online_Services C ON A.customer_id = C.customer_id
LEFT JOIN NovPortfolio.dbo.Payment_Info D ON A.customer_id = D.customer_id
LEFT JOIN NovPortfolio.dbo.Service_Options E ON A.customer_id = E.customer_id
LEFT JOIN NovPortfolio.dbo.Status_Analysis F ON A.customer_id = F.customer_id
WHERE F.customer_status = 'Churned'
GROUP BY D.contract
ORDER BY COUNT(A.customer_id) DESC

SELECT D.payment_method,COUNT(A.customer_id) AS count_customers
FROM NovPortfolio.dbo.Customer_Info A
LEFT JOIN NovPortfolio.dbo.Location_Data B ON A.customer_id = B.customer_id
LEFT JOIN NovPortfolio.dbo.Online_Services C ON A.customer_id = C.customer_id
LEFT JOIN NovPortfolio.dbo.Payment_Info D ON A.customer_id = D.customer_id
LEFT JOIN NovPortfolio.dbo.Service_Options E ON A.customer_id = E.customer_id
LEFT JOIN NovPortfolio.dbo.Status_Analysis F ON A.customer_id = F.customer_id
WHERE F.customer_status = 'Churned'
GROUP BY D.payment_method
ORDER BY COUNT(A.customer_id) DESC

SELECT E.offer,COUNT(A.customer_id) AS count_customers
FROM NovPortfolio.dbo.Customer_Info A
LEFT JOIN NovPortfolio.dbo.Location_Data B ON A.customer_id = B.customer_id
LEFT JOIN NovPortfolio.dbo.Online_Services C ON A.customer_id = C.customer_id
LEFT JOIN NovPortfolio.dbo.Payment_Info D ON A.customer_id = D.customer_id
LEFT JOIN NovPortfolio.dbo.Service_Options E ON A.customer_id = E.customer_id
LEFT JOIN NovPortfolio.dbo.Status_Analysis F ON A.customer_id = F.customer_id
WHERE F.customer_status = 'Churned'
GROUP BY E.offer
ORDER BY COUNT(A.customer_id) DESC