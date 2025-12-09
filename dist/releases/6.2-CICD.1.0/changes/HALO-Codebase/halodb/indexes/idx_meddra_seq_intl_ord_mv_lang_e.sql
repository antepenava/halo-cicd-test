-- liquibase formatted sql
-- changeset HALODB:1764329191034 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_intl_ord_mv_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_intl_ord_mv_lang_e.sql:null:6689a06b04cf30fdbdbb7beebc10bdfe6a28544d:create

create index halodb.idx_meddra_seq_intl_ord_mv_lang_e on
    halodb.meddra_seq_intl_ord (
        meddra_version,
        language_code,
        entity_id
    );

