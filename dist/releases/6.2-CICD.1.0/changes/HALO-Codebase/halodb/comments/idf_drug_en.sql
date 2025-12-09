-- liquibase formatted sql
-- changeset halodb:1764246566233 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\idf_drug_en.sql
-- sqlcl_snapshot src/database/halodb/comments/idf_drug_en.sql:null:410bffcd2c0b6ae574151f99a46b2931e35fed78:create

comment on column halodb.idf_drug_en.drug_code is
    'PK; 1~9 Byte alpha-numeric characters.';

comment on column halodb.idf_drug_en.drug_name is
    'Uppercase drug name in English.';

comment on column halodb.idf_drug_en.entity_id is
    'The Tenant identifier owning the data.';

comment on column halodb.idf_drug_en.inn_flag is
    'If the English name is INN, set to 1; Otherwise null.';

comment on column halodb.idf_drug_en.jan_flag is
    'If the English name is JAN, set to 1; Otherwise null.';

comment on column halodb.idf_drug_en.last_modified_date is
    'The timestamp the record was last inserted/updated in the table.';

comment on column halodb.idf_drug_en.loaded_timestamp is
    'The timestamp at which the data was imported from the load table.';

comment on column halodb.idf_drug_en.maintenance_flag is
    'Accepts values A: New, B: Change, and C: Delete.';

comment on column halodb.idf_drug_en.maintenance_seq is
    'Unique serial number assigned to each occurrence of a new record.';

comment on column halodb.idf_drug_en.maintenance_time is
    'Time of maintenance expressed as YYMM.';

comment on column halodb.idf_drug_en.processed_timestamp is
    'The timestamp at which the data was consumed and processed into IDF_DRUG_COMBINED.';

comment on column halodb.idf_drug_en.release_file_type is
    'Whether the data was loaded from an All, New, or Change file';

comment on column halodb.idf_drug_en.release_version is
    'Year and Month of the IDF release file version.';

