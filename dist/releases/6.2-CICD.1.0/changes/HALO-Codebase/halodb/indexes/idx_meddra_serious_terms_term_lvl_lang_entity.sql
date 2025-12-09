-- liquibase formatted sql
-- changeset HALODB:1764329195025 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_serious_terms_term_lvl_lang_entity.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_serious_terms_term_lvl_lang_entity.sql:null:2d2ccaf3729e2798a1091bbd534e804a7ad2b08d:create

create index halodb.idx_meddra_serious_terms_term_lvl_lang_entity on
    halodb.meddra_serious_terms (
        term,
        term_level,
        language_code,
        entity_id
    );

