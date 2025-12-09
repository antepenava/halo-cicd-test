-- liquibase formatted sql
-- changeset HALODB:1764329112193 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_collection_x_prd_id_rev.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_collection_x_prd_id_rev.sql:null:e40302ab842eb6d95d6c6c16e34988aed0740076:create

create index halodb.idx_gom_collection_x_prd_id_rev on
    halodb.gom_collection_x_prd (
        master_id,
        revision
    );

