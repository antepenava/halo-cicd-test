-- liquibase formatted sql
-- changeset HALODB:1764329186950 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_pt_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_pt_name_u.sql:null:0f02f42d82343302264b860e21daf39562b71e9a:create

create index halodb.idx_meddra_seq_hierarchy_pt_name_u on
    halodb.meddra_seq_hierarchy ( upper(pt_name) );

