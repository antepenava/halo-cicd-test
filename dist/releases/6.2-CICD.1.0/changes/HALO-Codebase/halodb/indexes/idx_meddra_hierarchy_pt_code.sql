-- liquibase formatted sql
-- changeset HALODB:1764329178847 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_pt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_pt_code.sql:null:94b4d6d294296a36be15851535364e2b36a51c58:create

create index halodb.idx_meddra_hierarchy_pt_code on
    halodb.meddra_hierarchy (
        pt_code
    );

