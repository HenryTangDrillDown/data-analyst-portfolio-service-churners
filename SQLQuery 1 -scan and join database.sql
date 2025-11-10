--scan and jointhe database
SELECT *
FROM NovPortfolio.dbo.Customer_Info A
LEFT JOIN NovPortfolio.dbo.Location_Data B ON A.customer_id = B.customer_id
LEFT JOIN NovPortfolio.dbo.Online_Services C ON A.customer_id = C.customer_id
LEFT JOIN NovPortfolio.dbo.Payment_Info D ON A.customer_id = D.customer_id
LEFT JOIN NovPortfolio.dbo.Service_Options E ON A.customer_id = E.customer_id
LEFT JOIN NovPortfolio.dbo.Status_Analysis F ON A.customer_id = F.customer_id