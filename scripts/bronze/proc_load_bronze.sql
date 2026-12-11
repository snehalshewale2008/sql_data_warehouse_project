/*
===============================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===============================================================================
Script Purpose:
    This stored procedure loads data into the 'bronze' schema from external CSV files.
    It performs the following actions:
    - Truncates the bronze tables before loading data.
    - Uses the `BULK INSERT` command to load data from csv Files to bronze tables.

Parameters:
    None.
      This stored procedure does not accept any parameters or return any values.

Usage Example:
    EXEC bronze.load_bronze;

Note:
    The BULK INSERT paths point to 'C:\sql\dwh_project\01_datasets\'.
    Change them to the folder where you saved the datasets.
===============================================================================
*/

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
DECLARE @start_time DATETIME,@end_time DATETIME,@start_batchtime DATETIME,@end_batchtime DATETIME;
	BEGIN TRY
		SET @start_batchtime = GETDATE();
		PRINT'===========================================';
		PRINT 'Loading Bronze Layer';
		PRINT'===========================================';

		PRINT'--------------------------------------------';
		PRINT'Loading crm Tables';
		PRINT'--------------------------------------------';
		

		SET @start_time = GETDATE();
		PRINT'>>Truncating Table:bronze.crm_cust_info';
		TRUNCATE TABLE bronze.crm_cust_info;
		PRINT'>>Inserting data into:bronze.crm_cust_info';
		BULK INSERT bronze.crm_cust_info
		FROM 'C:\00_Work\DATAENGNEERING\sql-data-warehouse-project-main\sql-data-warehouse-project-main\01_datasets\source_crm\cust_info.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'>> Load Duration:'+ CAST(DATEDIFF(second,@start_time,@end_time)AS NVARCHAR)+'seconds';
		PRINT'----------------------------------------------------';
		SET @start_time = GETDATE()
		PRINT'>>Truncating Table:bronze.crm_prd_info';
		TRUNCATE TABLE bronze.crm_prd_info;
		PRINT'>>Inserting data into:bronze.crm_prd_info';
		BULK INSERT bronze.crm_prd_info
		FROM 'C:\00_Work\DATAENGNEERING\sql-data-warehouse-project-main\sql-data-warehouse-project-main\01_datasets\source_crm\prd_info.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'>> Loading Duration :'+ CAST(DATEDIFF(second,@start_time,@start_time)AS NVARCHAR)+'seconds';
		PRINT'---------------------------------------------------------------';

		SET @start_time = GETDATE();
		PRINT'>>Truncating Table:bronze.crm_sales_details';
		TRUNCATE TABLE bronze.crm_sales_details;
		PRINT'>>Inserting data into:bronze.crm_sales_details';
		BULK INSERT bronze.crm_sales_details
		FROM 'C:\00_Work\DATAENGNEERING\sql-data-warehouse-project-main\sql-data-warehouse-project-main\01_datasets\source_crm\sales_details.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'>> Loading Duration :'+ CAST(DATEDIFF(second,@start_time,@start_time)AS NVARCHAR)+'seconds';
		PRINT'---------------------------------------------------------------';

		PRINT'--------------------------------------------';
		PRINT'Loading erp Tables';
		PRINT'--------------------------------------------';

		SET @start_time = GETDATE();
		PRINT'>>Truncating Table:bronze.erp_cust_az12';
		TRUNCATE TABLE bronze.erp_cust_az12;
		PRINT'>>Inserting data into:bronze.erp_cust_az12';
		BULK INSERT bronze.erp_cust_az12
		FROM 'C:\00_Work\DATAENGNEERING\sql-data-warehouse-project-main\sql-data-warehouse-project-main\01_datasets\source_erp\CUST_AZ12.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'>> Loading Duration :'+ CAST(DATEDIFF(second,@start_time,@start_time)AS NVARCHAR)+'seconds';
		PRINT'---------------------------------------------------------------';

		SET @start_time = GETDATE();
		PRINT'>>Truncating Table:bronze.erp_loc_a101';
		TRUNCATE TABLE bronze.erp_loc_a101;
		PRINT'>>Inserting data into:bronze.erp_loc_a101';
		BULK INSERT bronze.erp_loc_a101
		FROM 'C:\00_Work\DATAENGNEERING\sql-data-warehouse-project-main\sql-data-warehouse-project-main\01_datasets\source_erp\LOC_A101.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'>> Loading Duration :'+ CAST(DATEDIFF(second,@start_time,@start_time)AS NVARCHAR)+'seconds';
		PRINT'---------------------------------------------------------------';

		SET @start_time = GETDATE();
		PRINT'>>Truncating Table:bronze.erp_cat_g1v2';
		TRUNCATE TABLE bronze.erp_px_cat_g1v2;
		PRINT'>>Inserting into:bronze.erp_cat_g1v2';
		BULK INSERT bronze.erp_px_cat_g1v2
		FROM 'C:\00_Work\DATAENGNEERING\sql-data-warehouse-project-main\sql-data-warehouse-project-main\01_datasets\source_erp\PX_CAT_G1V2.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'>> Loading Duration :'+ CAST(DATEDIFF(second,@start_time,@start_time)AS NVARCHAR)+'seconds';
		PRINT'---------------------------------------------------------------';

		SET @end_batchtime = GETDATE();
		PRINT'======================================================';
		PRINT' Bronze Layer loading completed!';
		PRINT'>> bronze Loding duration: '+CAST(DATEDIFF(second,@start_batchtime,@end_batchtime)AS NVARCHAR)+'seconds';
		PRINT'======================================================';
	END TRY
	BEGIN CATCH
		PRINT'============================================================';
		PRINT'ERROR OCCUERD DURING LOADING BRONZE LAYER';
		PRINT'Error Message:'+ ERROR_MESSAGE();
		PRINT'Error Number:'+ CAST(ERROR_NUMBER()AS VARCHAR);
		PRINT'Error State:'+ CAST(ERROR_STATE()AS VARCHAR);
		PRINT'============================================================';


	END CATCH
END
