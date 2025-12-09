-- liquibase formatted sql
-- changeset HALODB:1764329186823 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_pt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_pt_code.sql:null:06f779fa36054b6cd2189491fb64ab9ba5cbec3e:create

create index halodb.idx_meddra_seq_hierarchy_pt_code on
    halodb.meddra_seq_hierarchy (
        pt_code
    );

