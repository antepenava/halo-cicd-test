-- liquibase formatted sql
-- changeset HALODB:1764329197621 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_llt_changes_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_llt_changes_last_modified_date.sql:null:9378eceee94eb5dba872865a660b987b2e399edc:create

create index halodb.idx_meddra_smq_llt_changes_last_modified_date on
    halodb.meddra_smq_llt_changes (
        last_modified_date
    );

