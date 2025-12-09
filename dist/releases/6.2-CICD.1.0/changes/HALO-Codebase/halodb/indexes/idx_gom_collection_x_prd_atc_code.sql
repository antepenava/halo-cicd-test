-- liquibase formatted sql
-- changeset HALODB:1764329110510 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_atc_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_atc_code.sql:null:a6b8203e3203ecb951bd4da4654cc75f94cf4f01:create

create index halodb.idx_gom_collection_x_prd_atc_code on
    halodb.gom_collection_x_prd (
        master_id,
        revision,
        atc_code
    );

