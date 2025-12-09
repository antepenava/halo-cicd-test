-- liquibase formatted sql
-- changeset HALODB:1764329201791 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_meddra_hlt_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_meddra_hlt_name_u.sql:null:79b4c4d9078322a03f1dbaae1cf45287b41d4b94:create

create index halodb.idx_meddra_x_collection_meddra_hlt_name_u on
    halodb.meddra_x_collection ( upper(meddra_hlt_name) );

