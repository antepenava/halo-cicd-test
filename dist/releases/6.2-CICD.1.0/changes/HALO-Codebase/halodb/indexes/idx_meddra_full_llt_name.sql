-- liquibase formatted sql
-- changeset HALODB:1764329176260 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_llt_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_llt_name.sql:null:97db0b7cb7d9938482ac5acb7a98375242743542:create

create index halodb.idx_meddra_full_llt_name on
    halodb.meddra_full (
        llt_name
    );

