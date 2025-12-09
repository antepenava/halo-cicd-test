-- liquibase formatted sql
-- changeset HALODB:1764329175825 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_hlt_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_hlt_name.sql:null:23b2121fcd869d7aac84dc69509759198a034aa3:create

create index halodb.idx_meddra_full_hlt_name on
    halodb.meddra_full (
        hlt_name
    );

