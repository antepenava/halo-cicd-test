-- liquibase formatted sql
-- changeset HALODB:1764329150967 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_prd_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_prd_id.sql:null:3de283d08a78062a87361b772b38e72b63b44b2e:create

create index halodb.idx_gpm_prd_id on
    halodb.gom_process_master (
        master_product_id
    );

