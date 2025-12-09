-- liquibase formatted sql
-- changeset HALODB:1764329185754 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_hlt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_hlt_code.sql:null:df8f61b06be14235bd78c57d4d2016461ac62fe6:create

create index halodb.idx_meddra_seq_hierarchy_hlt_code on
    halodb.meddra_seq_hierarchy (
        hlt_code
    );

