-- liquibase formatted sql
-- changeset HALODB:1764329197784 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_x_pt_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_x_pt_last_modified_date.sql:null:cf9802becd138551876caff3c4b684aa66ddeabe:create

create index halodb.idx_meddra_smq_x_pt_last_modified_date on
    halodb.meddra_smq_x_pt (
        last_modified_date
    );

