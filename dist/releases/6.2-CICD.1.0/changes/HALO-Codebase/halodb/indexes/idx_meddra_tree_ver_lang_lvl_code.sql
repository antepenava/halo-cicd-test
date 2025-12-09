-- liquibase formatted sql
-- changeset HALODB:1764329200847 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_tree_ver_lang_lvl_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_tree_ver_lang_lvl_code.sql:null:0b8403d9f94f558031b149a48fbf40731aa19df1:create

create index halodb.idx_meddra_tree_ver_lang_lvl_code on
    halodb.meddra_tree (
        meddra_version,
        language_code,
        meddra_level,
        meddra_code
    );

