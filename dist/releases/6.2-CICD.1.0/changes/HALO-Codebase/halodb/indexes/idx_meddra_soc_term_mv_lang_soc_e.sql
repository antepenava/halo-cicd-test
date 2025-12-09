-- liquibase formatted sql
-- changeset HALODB:1764329198884 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_soc_term_mv_lang_soc_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_soc_term_mv_lang_soc_e.sql:null:f50f1e8e6029d4e90957b5d8ed0aa24eab217d24:create

create unique index halodb.idx_meddra_soc_term_mv_lang_soc_e on
    halodb.meddra_soc_term (
        meddra_version,
        language_code,
        soc_code,
        entity_id
    );

