-- liquibase formatted sql
-- changeset HALODB:1764329178997 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_pt_soc_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_pt_soc_code.sql:null:86fffc06a4d790548bf7ff98edea93d2b046f9aa:create

create index halodb.idx_meddra_hierarchy_pt_soc_code on
    halodb.meddra_hierarchy (
        pt_soc_code
    );

