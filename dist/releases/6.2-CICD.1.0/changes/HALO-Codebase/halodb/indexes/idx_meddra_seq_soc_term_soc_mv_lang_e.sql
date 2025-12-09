-- liquibase formatted sql
-- changeset HALODB:1764329194866 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_soc_term_soc_mv_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_soc_term_soc_mv_lang_e.sql:null:5e0ab9a635a41671dd4270b34f349cd7e4eda089:create

create index halodb.idx_meddra_seq_soc_term_soc_mv_lang_e on
    halodb.meddra_seq_soc_term (
        soc_code,
        meddra_version,
        language_code,
        entity_id
    );

