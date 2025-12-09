-- liquibase formatted sql
-- changeset halodb:1764246566481 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\idf_formulation_load.sql
-- sqlcl_snapshot src/database/halodb/comments/idf_formulation_load.sql:null:bdde995e545057b8bd700c6abbd2067b6f5e7cc7:create

comment on column halodb.idf_formulation_load.dosage_form_code is
    'PK; Maps to column "DOSAGE_FORM_CODE" in IDF Drug Dictionary.';

comment on column halodb.idf_formulation_load.dosage_form_en is
    'Dosage form name in English';

comment on column halodb.idf_formulation_load.dosage_form_kanji is
    'Dosage form name in Japanese Kanji.';

comment on column halodb.idf_formulation_load.entity_id is
    'The Tenant identifier owning the data.';

comment on column halodb.idf_formulation_load.last_modified_date is
    'The timestamp the record was last inserted/updated in the table.';

comment on column halodb.idf_formulation_load.loaded_timestamp is
    'The timestamp at which the data was imported from the load table.';

comment on column halodb.idf_formulation_load.usage_classification is
    'Maps to column "USAGE_CLASSIFICATION_1" in IDF Drug Dictionary, bearing values 1, 4, 6, 8, or null.';

