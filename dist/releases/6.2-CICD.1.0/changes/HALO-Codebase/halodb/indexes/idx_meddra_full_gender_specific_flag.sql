-- liquibase formatted sql
-- changeset HALODB:1764329175463 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_gender_specific_flag.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_gender_specific_flag.sql:null:0e510fed67d978e04f8206bc2b2147d394b1011b:create

create index halodb.idx_meddra_full_gender_specific_flag on
    halodb.meddra_full (
        gender_specific_flag
    );

