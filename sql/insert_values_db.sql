USE [AdventureWorksLT2022]
GO

INSERT INTO [SalesLT].[Product]
           ([Name]
           ,[ProductNumber]
           ,[Color]
           ,[StandardCost]
           ,[ListPrice]
           ,[Size]
           ,[Weight]
           ,[ProductCategoryID]
           ,[ProductModelID]
           ,[SellStartDate]
           ,[SellEndDate]
           ,[DiscontinuedDate]
           ,[ThumbNailPhoto]
           ,[ThumbnailPhotoFileName]
           ,[rowguid]
           ,[ModifiedDate])
     VALUES
        -- 1️ Mountain Bike Helmet
		('Mountain Bike Helmet', 'HLMT-001', 'Red', 15.00, 39.99, 'M', 0.45, 23, 17, '2022-01-01', NULL, NULL, 0x, 'helmet_red_small.jpg', NEWID(), GETDATE()),

		-- 2️ Trail Running Shoes
		('Trail Running Shoes', 'SHOE-TR-002', 'Blue', 35.50, 79.99, '42', 0.90, 25, 22, '2023-03-10', NULL, NULL, NULL, 'trail_shoe_blue.jpg', NEWID(), GETDATE()),

		-- 3️ Water Bottle 750ml
		('Water Bottle 750ml', 'WB-750', 'Clear', 2.50, 9.99, NULL, 0.15, 19, 15, '2023-06-05', NULL, NULL, 0x, 'bottle_750_clear.jpg', NEWID(), GETDATE()),

		-- 4️ Cycling Gloves
		('Cycling Gloves', 'GLV-CY-004', 'Black', 5.00, 14.99, 'L', 0.10, 21, 16, '2024-02-15', NULL, NULL, NULL, 'cycling_gloves_black.jpg', NEWID(), GETDATE()),

		-- 5️ Fitness Smartwatch
		('Fitness Smartwatch', 'WTCH-FT-005', 'Gray', 50.00, 149.99, NULL, 0.12, 30, 27, '2024-05-01', NULL, NULL, NULL, 'smartwatch_gray.jpg', NEWID(), GETDATE());

GO


