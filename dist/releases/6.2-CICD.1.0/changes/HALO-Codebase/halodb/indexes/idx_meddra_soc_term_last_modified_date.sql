-- liquibase formatted sql
-- changeset HALODB:1764329198647 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_soc_term_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_soc_term_last_modified_date.sql:null:a0ebeb7ad40c916cfa3d7f19c0415b38797be637:create

create index halodb.idx_meddra_soc_term_last_modified_date on
    halodb.meddra_soc_term (
        last_modified_date
    );

