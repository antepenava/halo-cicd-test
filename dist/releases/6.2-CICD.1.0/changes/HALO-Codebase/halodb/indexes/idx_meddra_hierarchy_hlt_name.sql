-- liquibase formatted sql
-- changeset HALODB:1764329177991 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_hlt_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_hlt_name.sql:null:46beeb8d76f15b1c802d5dedd63910e6762fafca:create

create index halodb.idx_meddra_hierarchy_hlt_name on
    halodb.meddra_hierarchy (
        hlt_name
    );

