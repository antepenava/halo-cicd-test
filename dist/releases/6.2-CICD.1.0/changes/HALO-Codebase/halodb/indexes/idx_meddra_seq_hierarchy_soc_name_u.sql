-- liquibase formatted sql
-- changeset HALODB:1764329187323 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_soc_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_soc_name_u.sql:null:003be01e304aee2a869252e3e05f1d054720a361:create

create index halodb.idx_meddra_seq_hierarchy_soc_name_u on
    halodb.meddra_seq_hierarchy ( upper(soc_name) );

