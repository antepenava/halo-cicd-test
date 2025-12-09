-- liquibase formatted sql
-- changeset HALODB:1764329175890 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_hlt_name_simplified.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_hlt_name_simplified.sql:null:99d6af834c6d07d65a3516e3829f7e59ca97f1c7:create

create index halodb.idx_meddra_full_hlt_name_simplified on
    halodb.meddra_full (
        hlt_name_simplified
    );

