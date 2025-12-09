-- liquibase formatted sql
-- changeset HALODB:1764329185817 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_hlt_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_hlt_name.sql:null:9a84d2997d24a4772eaf433db4616c334e262148:create

create index halodb.idx_meddra_seq_hierarchy_hlt_name on
    halodb.meddra_seq_hierarchy (
        hlt_name
    );

