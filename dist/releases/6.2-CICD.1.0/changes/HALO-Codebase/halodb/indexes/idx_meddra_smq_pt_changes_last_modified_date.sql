-- liquibase formatted sql
-- changeset HALODB:1764329197731 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_pt_changes_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_pt_changes_last_modified_date.sql:null:26bdb5ba36e244173c4646353af7fa7312d4bbdc:create

create index halodb.idx_meddra_smq_pt_changes_last_modified_date on
    halodb.meddra_smq_pt_changes (
        last_modified_date
    );

