-- liquibase formatted sql
-- changeset HALODB:1764329196879 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_list_smq_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_list_smq_code.sql:null:797a22f150c8860161bd6658a3820a12adc27bad:create

create index halodb.idx_meddra_smq_list_smq_code on
    halodb.meddra_smq_list (
        smq_code
    );

