-- liquibase formatted sql
-- changeset HALODB:1764329187201 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_soc_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_soc_code.sql:null:c8622029496e7f10b732a5f786d14eed7622d26e:create

create index halodb.idx_meddra_seq_hierarchy_soc_code on
    halodb.meddra_seq_hierarchy (
        soc_code
    );

