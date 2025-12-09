-- liquibase formatted sql
-- changeset HALODB:1764329180002 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_history_term_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_history_term_code.sql:null:b0446f8aaf7a8f52be2b25d92fac0a659e2da160:create

create index halodb.idx_meddra_history_term_code on
    halodb.meddra_history (
        term_code
    );

