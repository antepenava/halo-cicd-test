-- liquibase formatted sql
-- changeset HALODB:1764329197052 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_list_smq_level.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_list_smq_level.sql:null:0f23af482ad4c00d3ccdf807b9b43f019dabf50e:create

create index halodb.idx_meddra_smq_list_smq_level on
    halodb.meddra_smq_list (
        smq_level
    );

