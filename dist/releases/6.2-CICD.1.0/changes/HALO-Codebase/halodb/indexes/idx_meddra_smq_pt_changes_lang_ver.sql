-- liquibase formatted sql
-- changeset HALODB:1764329197676 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_pt_changes_lang_ver.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_pt_changes_lang_ver.sql:null:ac759d6d575c0786799896af6908a4b17c26a260:create

create index halodb.idx_meddra_smq_pt_changes_lang_ver on
    halodb.meddra_smq_pt_changes (
        meddra_version,
        language_code
    );

