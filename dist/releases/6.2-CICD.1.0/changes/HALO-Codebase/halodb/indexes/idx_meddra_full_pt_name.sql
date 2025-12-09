-- liquibase formatted sql
-- changeset HALODB:1764329177095 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_pt_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_pt_name.sql:null:d4dd9d8afc77da3a4c3f68d451b6baeb0d39475d:create

create index halodb.idx_meddra_full_pt_name on
    halodb.meddra_full (
        pt_name
    );

