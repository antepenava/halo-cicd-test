-- liquibase formatted sql
-- changeset HALODB:1764329197387 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_list_smq_source_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_list_smq_source_u.sql:null:41b148100b86e89278745eadcca1034d25e39435:create

create index halodb.idx_meddra_smq_list_smq_source_u on
    halodb.meddra_smq_list ( upper(smq_source) );

