-- liquibase formatted sql
-- changeset halodb:1764246566281 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\idf_drug_en_load.sql
-- sqlcl_snapshot src/database/halodb/comments/idf_drug_en_load.sql:null:c720b90dbebcbc96e8b08ad28539b44c38c3e6d5:create

comment on column halodb.idf_drug_en_load.drug_code is
    'PK; 1~9 Byte alpha-numeric characters.';

comment on column halodb.idf_drug_en_load.drug_name is
    'Uppercase drug name in English.';

comment on column halodb.idf_drug_en_load.entity_id is
    'The Tenant identifier owning the data.';

comment on column halodb.idf_drug_en_load.inn_flag is
    'If the English name is INN, set to 1; Otherwise null.';

comment on column halodb.idf_drug_en_load.jan_flag is
    'If the English name is JAN, set to 1; Otherwise null.';

comment on column halodb.idf_drug_en_load.last_modified_date is
    'The timestamp the record was last inserted/updated in the table.';

comment on column halodb.idf_drug_en_load.loaded_timestamp is
    'The timestamp at which the data was imported from the load table.';

comment on column halodb.idf_drug_en_load.maintenance_flag is
    'Accepts values A: New, B: Change, and C: Delete.';

comment on column halodb.idf_drug_en_load.maintenance_seq is
    'Unique serial number assigned to each occurrence of a new record.';

comment on column halodb.idf_drug_en_load.maintenance_time is
    'Time of maintenance expressed as YYMM.';

comment on column halodb.idf_drug_en_load.release_file_type is
    'Whether the data was loaded from an All, New, or Change file';

comment on column halodb.idf_drug_en_load.release_version is
    'Year and Month of the IDF release file version.';

