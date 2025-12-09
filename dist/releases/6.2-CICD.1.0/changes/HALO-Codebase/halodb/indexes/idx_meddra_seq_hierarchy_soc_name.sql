-- liquibase formatted sql
-- changeset HALODB:1764329187263 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_soc_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_soc_name.sql:null:01ac74aba7160c2b581da4000ef037fbab84f0ee:create

create index halodb.idx_meddra_seq_hierarchy_soc_name on
    halodb.meddra_seq_hierarchy (
        soc_name
    );

