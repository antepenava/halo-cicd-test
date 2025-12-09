-- liquibase formatted sql
-- changeset HALODB:1764329197557 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_llt_changes_lang_ver.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_llt_changes_lang_ver.sql:null:934e81041c3d7822e1b4f8bd0b6b2f4a51994f59:create

create index halodb.idx_meddra_smq_llt_changes_lang_ver on
    halodb.meddra_smq_llt_changes (
        meddra_version,
        language_code
    );

