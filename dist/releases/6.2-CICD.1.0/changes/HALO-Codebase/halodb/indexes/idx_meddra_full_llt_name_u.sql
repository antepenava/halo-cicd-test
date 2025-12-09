-- liquibase formatted sql
-- changeset HALODB:1764329176380 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_llt_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_llt_name_u.sql:null:e3187599a7782da986aab0fcf78db41d2742c2f1:create

create index halodb.idx_meddra_full_llt_name_u on
    halodb.meddra_full (
        llt_name_u
    );

