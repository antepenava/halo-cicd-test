-- liquibase formatted sql
-- changeset HALODB:1764329176200 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_llt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_llt_code.sql:null:1f2462ea517fbb8fccdd98e32bbb7baebe8d08e6:create

create index halodb.idx_meddra_full_llt_code on
    halodb.meddra_full (
        llt_code
    );

