-- liquibase formatted sql
-- changeset HALODB:1764329168452 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_formulation_dosage_form_kanji_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_formulation_dosage_form_kanji_e.sql:null:d4663e71bfb86ecc9a0e83e24ba5ff2d142dbfde:create

create index halodb.idx_idf_formulation_dosage_form_kanji_e on
    halodb.idf_formulation (
        dosage_form_kanji,
        entity_id
    );

