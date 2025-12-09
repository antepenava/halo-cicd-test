-- liquibase formatted sql
-- changeset HALODB:1764329196936 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_list_smq_description.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_list_smq_description.sql:null:4a6052f0be5ef590b5aec663a2e92e10bb996828:create

create index halodb.idx_meddra_smq_list_smq_description on
    halodb.meddra_smq_list (
        smq_description
    );

