-- liquibase formatted sql
-- changeset HALODB:1764329183083 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_low_level_term_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_low_level_term_language_code.sql:null:75284af4f0b7910dbc5ae6fb1a2664eb826d423d:create

create index halodb.idx_meddra_low_level_term_language_code on
    halodb.meddra_low_level_term (
        language_code
    );

