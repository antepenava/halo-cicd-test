-- liquibase formatted sql
-- changeset HALODB:1764329197159 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_list_smq_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_list_smq_name_u.sql:null:6a0ad3369b27515a7d8bea1f7a12436d9a55df90:create

create index halodb.idx_meddra_smq_list_smq_name_u on
    halodb.meddra_smq_list ( upper(smq_name) );

