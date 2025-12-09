-- liquibase formatted sql
-- changeset HALODB:1764329186759 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_primary_soc_flag.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_primary_soc_flag.sql:null:2c306d6203d2efdb534e03f373a4fb5acc15bfd2:create

create index halodb.idx_meddra_seq_hierarchy_primary_soc_flag on
    halodb.meddra_seq_hierarchy (
        primary_soc_flag
    );

