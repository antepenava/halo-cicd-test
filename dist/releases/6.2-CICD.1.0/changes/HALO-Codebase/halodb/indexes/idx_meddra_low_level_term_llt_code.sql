-- liquibase formatted sql
-- changeset HALODB:1764329183216 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_low_level_term_llt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_low_level_term_llt_code.sql:null:4f367f0f16f36be701a04dde3adc137dba895fdc:create

create index halodb.idx_meddra_low_level_term_llt_code on
    halodb.meddra_low_level_term (
        llt_code
    );

