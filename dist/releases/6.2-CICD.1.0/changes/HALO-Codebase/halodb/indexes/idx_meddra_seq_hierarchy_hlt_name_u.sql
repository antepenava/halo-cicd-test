-- liquibase formatted sql
-- changeset HALODB:1764329185885 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_hlt_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_hlt_name_u.sql:null:f768d7f3a94f2a2e4c5aaa14af6250276d98f369:create

create index halodb.idx_meddra_seq_hierarchy_hlt_name_u on
    halodb.meddra_seq_hierarchy ( upper(hlt_name) );

