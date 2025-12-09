-- liquibase formatted sql
-- changeset HALODB:1764329185950 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_language_code.sql:null:8ee6aa01c3cedb0771b02227c844c8545ebb425e:create

create index halodb.idx_meddra_seq_hierarchy_language_code on
    halodb.meddra_seq_hierarchy (
        language_code
    );

