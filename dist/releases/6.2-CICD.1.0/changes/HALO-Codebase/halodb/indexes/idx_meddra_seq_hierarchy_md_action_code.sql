-- liquibase formatted sql
-- changeset HALODB:1764329186164 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_md_action_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_md_action_code.sql:null:d62db42764e9501a22371f300e9d3f4142e664da:create

create index halodb.idx_meddra_seq_hierarchy_md_action_code on
    halodb.meddra_seq_hierarchy (
        md_action_code
    );

