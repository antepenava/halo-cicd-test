-- liquibase formatted sql
-- changeset HALODB:1764329196989 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_list_smq_description_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_list_smq_description_u.sql:null:0fe6f828c0c8e72a22f7d5696b544746c318bb19:create

create index halodb.idx_meddra_smq_list_smq_description_u on
    halodb.meddra_smq_list ( upper(smq_description) );

