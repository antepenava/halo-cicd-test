-- liquibase formatted sql
-- changeset HALODB:1764329187018 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_pt_soc_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_pt_soc_code.sql:null:bcb42f9c5d64cf0be3397de6911bfadaafe49e74:create

create index halodb.idx_meddra_seq_hierarchy_pt_soc_code on
    halodb.meddra_seq_hierarchy (
        pt_soc_code
    );

