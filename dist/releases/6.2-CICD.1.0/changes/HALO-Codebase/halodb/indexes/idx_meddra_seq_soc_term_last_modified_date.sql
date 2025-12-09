-- liquibase formatted sql
-- changeset HALODB:1764329194402 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_soc_term_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_soc_term_last_modified_date.sql:null:e9e700cbc06b8154f6a05ec8e1ec7d95215d6e68:create

create index halodb.idx_meddra_seq_soc_term_last_modified_date on
    halodb.meddra_seq_soc_term (
        last_modified_date
    );

