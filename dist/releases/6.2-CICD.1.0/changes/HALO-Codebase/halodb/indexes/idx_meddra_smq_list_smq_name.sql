-- liquibase formatted sql
-- changeset HALODB:1764329197106 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_list_smq_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_list_smq_name.sql:null:9ad3af4c55b5ac53f7b66cf2bff7d0eaf917f459:create

create index halodb.idx_meddra_smq_list_smq_name on
    halodb.meddra_smq_list (
        smq_name
    );

