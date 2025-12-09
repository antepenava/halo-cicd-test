-- liquibase formatted sql
-- changeset HALODB:1764329200465 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_tree_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_tree_language_code.sql:null:a3e57a101ccb3f7903706e4dd60c9020a87776f8:create

create index halodb.idx_meddra_tree_language_code on
    halodb.meddra_tree (
        language_code
    );

