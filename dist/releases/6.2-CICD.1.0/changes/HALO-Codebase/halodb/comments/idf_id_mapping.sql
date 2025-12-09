-- liquibase formatted sql
-- changeset halodb:1764246566526 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\idf_id_mapping.sql
-- sqlcl_snapshot src/database/halodb/comments/idf_id_mapping.sql:null:83f516769cf83e562e01f7db4bbcd82518865fcd:create

comment on column halodb.idf_id_mapping.dddrcode is
    'Maps to column "USAGE_CLASSIFICATION_1" in IDF Drug Dictionary, bearing values 1, 4, 6, 8, or null.';

comment on column halodb.idf_id_mapping.entity_id is
    'The Tenant identifier owning the data.';

comment on column halodb.idf_id_mapping.idfcode is
    'PK; Maps to column "DOSAGE_FORM_CODE" in IDF Drug Dictionary.';

comment on column halodb.idf_id_mapping.last_modified_date is
    'The timestamp the record was last inserted/updated in the table.';

comment on column halodb.idf_id_mapping.loaded_timestamp is
    'The timestamp at which the data was imported from the load table.';

comment on column halodb.idf_id_mapping.who_dde_hd is
    'Dosage form name in Japanese Kanji.';

