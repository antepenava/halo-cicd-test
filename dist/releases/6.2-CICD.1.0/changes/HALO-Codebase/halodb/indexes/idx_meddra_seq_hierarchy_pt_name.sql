-- liquibase formatted sql
-- changeset HALODB:1764329186885 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_pt_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_pt_name.sql:null:2fc17a2c13f8cb058e762c971589697f4194684e:create

create index halodb.idx_meddra_seq_hierarchy_pt_name on
    halodb.meddra_seq_hierarchy (
        pt_name
    );

