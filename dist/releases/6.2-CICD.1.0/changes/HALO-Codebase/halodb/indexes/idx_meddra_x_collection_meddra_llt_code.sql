-- liquibase formatted sql
-- changeset HALODB:1764329201855 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_x_collection_meddra_llt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_x_collection_meddra_llt_code.sql:null:b33c996c540dc1c17a4543f19b4f2d23989b512a:create

create index halodb.idx_meddra_x_collection_meddra_llt_code on
    halodb.meddra_x_collection (
        meddra_llt_code
    );

