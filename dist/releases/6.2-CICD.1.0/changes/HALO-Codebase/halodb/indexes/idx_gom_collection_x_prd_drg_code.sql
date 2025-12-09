-- liquibase formatted sql
-- changeset HALODB:1764329111218 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_drg_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_drg_code.sql:null:9621de571046fa570c80c519fd7911c1a8248cce:create

create index halodb.idx_gom_collection_x_prd_drg_code on
    halodb.gom_collection_x_prd (
        master_id,
        revision,
        who_drug_code
    );

