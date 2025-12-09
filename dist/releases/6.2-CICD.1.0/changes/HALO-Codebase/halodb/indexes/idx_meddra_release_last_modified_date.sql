-- liquibase formatted sql
-- changeset HALODB:1764329185354 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_release_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_release_last_modified_date.sql:null:6c1cd2417412cc82370d58c78b92d7210bf9fddf:create

create index halodb.idx_meddra_release_last_modified_date on
    halodb.meddra_release (
        last_modified_date
    );

