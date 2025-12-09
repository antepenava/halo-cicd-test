-- liquibase formatted sql
-- changeset HALODB:1764329197886 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_x_pt_smq_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_x_pt_smq_id.sql:null:758a7cdc439627404bea76eac1886796f305d880:create

create index halodb.idx_meddra_smq_x_pt_smq_id on
    halodb.meddra_smq_x_pt (
        smq_id
    );

