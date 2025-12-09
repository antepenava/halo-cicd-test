-- liquibase formatted sql
-- changeset HALODB:1764329175338 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_all_names_simplified.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_all_names_simplified.sql:null:b4932fd80b102abed5809367c52d67823efd83bc:create

create index halodb.idx_meddra_full_all_names_simplified on
    halodb.meddra_full (
        all_names_simplified
    );

