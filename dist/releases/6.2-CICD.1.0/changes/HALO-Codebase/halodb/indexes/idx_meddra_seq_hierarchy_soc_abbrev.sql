-- liquibase formatted sql
-- changeset HALODB:1764329187078 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_soc_abbrev.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_soc_abbrev.sql:null:081d69a500ebc6fc9f2e499d94a6d48396d5ee91:create

create index halodb.idx_meddra_seq_hierarchy_soc_abbrev on
    halodb.meddra_seq_hierarchy (
        soc_abbrev
    );

