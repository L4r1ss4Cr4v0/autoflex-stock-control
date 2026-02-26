BEGIN TRY

BEGIN TRAN;

-- CreateTable
CREATE TABLE [dbo].[products] (
    [id] INT NOT NULL IDENTITY(1,1),
    [code] VARCHAR(20) NOT NULL,
    [name] VARCHAR(100) NOT NULL,
    [value] DECIMAL(10,2) NOT NULL,
    [createdAt] DATETIME2 NOT NULL CONSTRAINT [products_createdAt_df] DEFAULT CURRENT_TIMESTAMP,
    [updatedAt] DATETIME2 NOT NULL,
    CONSTRAINT [products_pkey] PRIMARY KEY CLUSTERED ([id]),
    CONSTRAINT [products_code_key] UNIQUE NONCLUSTERED ([code])
);

-- CreateTable
CREATE TABLE [dbo].[raw_materials] (
    [id] INT NOT NULL IDENTITY(1,1),
    [code] VARCHAR(20) NOT NULL,
    [name] VARCHAR(100) NOT NULL,
    [stockQuantity] DECIMAL(10,3) NOT NULL,
    [createdAt] DATETIME2 NOT NULL CONSTRAINT [raw_materials_createdAt_df] DEFAULT CURRENT_TIMESTAMP,
    [updatedAt] DATETIME2 NOT NULL,
    CONSTRAINT [raw_materials_pkey] PRIMARY KEY CLUSTERED ([id]),
    CONSTRAINT [raw_materials_code_key] UNIQUE NONCLUSTERED ([code])
);

-- CreateTable
CREATE TABLE [dbo].[product_materials] (
    [id] INT NOT NULL IDENTITY(1,1),
    [productId] INT NOT NULL,
    [rawMaterialId] INT NOT NULL,
    [quantity] DECIMAL(10,3) NOT NULL,
    CONSTRAINT [product_materials_pkey] PRIMARY KEY CLUSTERED ([id]),
    CONSTRAINT [product_materials_productId_rawMaterialId_key] UNIQUE NONCLUSTERED ([productId],[rawMaterialId])
);

-- AddForeignKey
ALTER TABLE [dbo].[product_materials] ADD CONSTRAINT [product_materials_productId_fkey] FOREIGN KEY ([productId]) REFERENCES [dbo].[products]([id]) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE [dbo].[product_materials] ADD CONSTRAINT [product_materials_rawMaterialId_fkey] FOREIGN KEY ([rawMaterialId]) REFERENCES [dbo].[raw_materials]([id]) ON DELETE CASCADE ON UPDATE CASCADE;

COMMIT TRAN;

END TRY
BEGIN CATCH

IF @@TRANCOUNT > 0
BEGIN
    ROLLBACK TRAN;
END;
THROW

END CATCH
