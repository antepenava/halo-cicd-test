-- liquibase formatted sql
-- changeset HALODB:1764329185498 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_release_mv_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_release_mv_lang.sql:null:f8429fdc4f601e72c57ddd0876e6adecad4bb95d:create

create index halodb.idx_meddra_release_mv_lang on
    halodb.meddra_release (
        meddra_version,
        language_code
    );

