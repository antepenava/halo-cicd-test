-- liquibase formatted sql
-- changeset HALODB:1764329201985 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_meddra_llt_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_meddra_llt_name_u.sql:null:901274ff4802542cb4b17ce0d0b811991c877fdf:create

create index halodb.idx_meddra_x_collection_meddra_llt_name_u on
    halodb.meddra_x_collection ( upper(meddra_llt_name) );

