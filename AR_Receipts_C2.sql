SELECT
	AICRA.RECEIPT_NUMBER as "Receipt Number"
	,ABA.STATUS
	,AICRA.AMOUNT AS  "Receipt Amount"
	,TO_CHAR(AICRA.RECEIPT_DATE,'MM/DD/YYYY') AS "Receipt Date"
	,TO_CHAR(AICRA.GL_DATE,'MM/DD/YYYY')  AS "Accounting Date"
	,TO_CHAR(NULL,'MM/DD/YYYY') AS "Conversion Date"
	,AICRA.CURRENCY_CODE AS Currency
	,NULL AS "Conversion Rate Type"
	,NULL AS "Conversion Rate"
	,NULL AS "Document Number"
	,HP.PARTY_NAME AS "Customer Name"
	,HCA.ACCOUNT_NUMBER AS "Customer Account Number"
	,hcsu.location AS "Customer Site"
	,NULL AS "Customer Bank Account"
	,NULL AS "Reference Value"
	,NULL AS "Reference Type"
	,NULL AS "Reference Amount"
	,NULL AS "Structured Payment Reference"
	,NULL AS "Customer Reason"
	,NULL AS "Customer Reference"
	,FABUV.BU_NAME AS "Business Unit"
FROM
	AR_INTERIM_CASH_RECEIPTS_ALL AICRA
	,hz_cust_accounts hca
	,AR_BATCHES_ALL ABA
	,hz_parties hp
	,hz_cust_site_uses_all hcsu
	,FUN_ALL_BUSINESS_UNITS_V FABUV
WHERE 1=1
	AND AICRA.BATCH_ID=ABA.BATCH_ID
	AND hca.cust_account_id = AICRA.PAY_FROM_CUSTOMER
	AND hp.party_id = hca.party_id
	AND AICRA.SITE_USE_ID = hcsu.SITE_USE_ID
	AND ABA.NAME IN (:P_BATCH_NAME)
	--AND AICRA.ORG_ID = FABUV.BU_ID
ORDER BY 
	ABA.STATUS
	,AICRA.RECEIPT_NUMBER