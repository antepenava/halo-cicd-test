-- liquibase formatted sql
-- changeset HALODB:1764329111710 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_flat_drg_code_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_flat_drg_code_e.sql:null:60e0cda559547420f08490e21a485b2ce51d4c17:create

create index halodb.idx_gom_collection_x_prd_flat_drg_code_e on
    halodb.gom_collection_x_prd_flat (
        master_id,
        revision,
        who_drug_code,
        entity_id
    );

