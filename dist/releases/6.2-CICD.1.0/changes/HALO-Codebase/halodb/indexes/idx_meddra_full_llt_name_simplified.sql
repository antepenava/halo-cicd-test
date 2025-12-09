-- liquibase formatted sql
-- changeset HALODB:1764329176320 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_llt_name_simplified.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_llt_name_simplified.sql:null:43188d7fbc1ff7170431abb4bb40f2aa5941489b:create

create index halodb.idx_meddra_full_llt_name_simplified on
    halodb.meddra_full (
        llt_name_simplified
    );

