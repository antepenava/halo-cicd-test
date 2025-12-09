-- liquibase formatted sql
-- changeset HALODB:1764329179829 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_history_mv_lang_tc_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_history_mv_lang_tc_e.sql:null:fc88a553ad20eedcd32b5733e38adc0168731e92:create

create index halodb.idx_meddra_history_mv_lang_tc_e on
    halodb.meddra_history (
        meddra_version,
        language_code,
        term_code,
        entity_id
    );

