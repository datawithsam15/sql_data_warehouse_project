/*
===============================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===============================================================================
Script Purpose:
    This stored procedure loads data into the 'bronze' schema from external CSV files. 
    It performs the following actions:
    - Truncates the bronze tables before loading data.
    - Uses the BULK INSERT command to load data from csv Files to bronze tables.

Parameters:
    None. 
    This stored procedure does not accept any parameters or return any values.

Usage Example:
    EXEC bronze.load_bronze;
===============================================================================
*/


CREATE OR ALTER PROCEDURE bronze.load_bronze AS 
BEGIN 
	DECLARE @start_time DATETIME, @end_time DATETIME;
	BEGIN TRY
	PRINT '============================================';
	PRINT 'Loading Bronze Layer';
	PRINT '============================================';

	PRINT '--------------------------------------------';
	PRINT 'Loading CRM Tables';
	PRINT '--------------------------------------------';

	SET @start_time = GETDATE();
	PRINT '>> Truncating Table: bronze.crm_cust_info';
	TRUNCATE TABLE bronze.crm_cust_info

	PRINT '>> Inserting Data Into: bronze.crm_cust_info';
	BULK INSERT bronze.crm_cust_info
	FROM 'C:\sql\BARA DW_FILE\source_crm\cust_info.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
	);
	SET @end_time = GETDATE();
	PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS VARCHAR) + 'seconds';
	PRINT '>> ----------------';


	SET @start_time = GETDATE();
	PRINT '>> Truncating Table: bronze.crm_prd_info';
	TRUNCATE TABLE bronze.crm_prd_info

	PRINT '>> Inserting Data Into: bronze.crm_prd_info';
	BULK INSERT bronze.crm_prd_info
	FROM 'C:\sql\BARA DW_FILE\source_crm\prd_info.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
	);
	SET @end_time = GETDATE();
	PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS VARCHAR) + 'seconds';
	PRINT '>> ----------------';

	
	SET @start_time = GETDATE();
	PRINT '>> Truncating Table: Bronze.crm_sales_details';
	TRUNCATE TABLE Bronze.crm_sales_details

	PRINT '>> Inserting Data Into: Bronze.crm_sales_details';
	BULK INSERT Bronze.crm_sales_details
	FROM 'C:\sql\BARA DW_FILE\source_crm\sales_details.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
	);
	SET @end_time = GETDATE();
	PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS VARCHAR) + 'seconds';
	PRINT '>> ----------------';


	PRINT '--------------------------------------------';
	PRINT 'Loading ERP Tables';
	PRINT '--------------------------------------------';


	
	SET @start_time = GETDATE();
	PRINT '>> Truncating Table: Bronze.erp_cust_az12';
	TRUNCATE TABLE Bronze.erp_cust_az12
	
	PRINT '>> Inserting Data Into:  Bronze.erp_cust_az12';
	BULK INSERT Bronze.erp_cust_az12
	FROM 'C:\sql\BARA DW_FILE\source_erp\CUST_AZ12.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
	);
	SET @end_time = GETDATE();
	PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS VARCHAR) + 'seconds';
	PRINT '>> ----------------';


	SET @start_time = GETDATE();
	PRINT '>> Truncating Table: Bronze.erp_loc_ai01';
	TRUNCATE TABLE Bronze.erp_loc_ai01

	PRINT '>> Inserting Data Into: Bronze.erp_loc_ai01';
	BULK INSERT Bronze.erp_loc_ai01
	FROM 'C:\sql\BARA DW_FILE\source_erp\LOC_A101.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
	);
	SET @end_time = GETDATE();
	PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS VARCHAR) + 'seconds';
	PRINT '>> ----------------';


	SET @start_time = GETDATE();
	PRINT '>> Truncating Table: Bronze.erp_px_cat_g1v2';
	TRUNCATE TABLE Bronze.erp_px_cat_g1v2

	PRINT '>> Inserting Data Into: Bronze.erp_px_cat_g1v2';
	BULK INSERT Bronze.erp_px_cat_g1v2
	FROM 'C:\sql\BARA DW_FILE\source_erp\PX_CAT_G1V2.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
	);
	SET @end_time = GETDATE();
	PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS VARCHAR) + 'seconds';
	PRINT '>> ----------------';

	END TRY
	BEGIN CATCH
		PRINT '============================================'
		PRINT 'ERROR OCCURED DURING LOADING BRONZE LAYER'
		PRINT 'Error Message' + ERROR_MESSAGE();
		PRINT 'Error Message' + CAST (ERROR_MESSAGE() AS VARCHAR);
		PRINT 'Error Message' + CAST (ERROR_MESSAGE() AS VARCHAR);
		PRINT '=============================================='
	END CATCH
END
