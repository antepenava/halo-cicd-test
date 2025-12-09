-- liquibase formatted sql
-- changeset HALODB:1764329111641 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_flat_drg_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_flat_drg_code.sql:null:9ce22f97da8a4e8ce275083f056f6e4b786701a2:create

create index halodb.idx_gom_collection_x_prd_flat_drg_code on
    halodb.gom_collection_x_prd_flat (
        master_id,
        revision,
        who_drug_code
    );

