-- liquibase formatted sql
-- changeset halodb:1764324990327 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\idf_drug_jp.sql
-- sqlcl_snapshot src/database/halodb/comments/idf_drug_jp.sql:null:bfc56142f79e2433e9a75ceb52beea6bc9bc3ab4:create

comment on column halodb.idf_drug_jp.drug_classification is
    '1 or Null. Describes whether idiomatic terms, i.e. abbreviations, may be used when reporting.';

comment on column halodb.idf_drug_jp.drug_code is
    'PK; 1~9 Byte alpha-numeric characters.';

comment on column halodb.idf_drug_jp.drug_code_category_1 is
    'Flag represents separate drug codes established for drugs with same ingredients, homologous drug class, and drug name depending on differences in dosage form and specification.'
    ;

comment on column halodb.idf_drug_jp.drug_code_category_2 is
    'Represents the number of digits of the drug code in the record.';

comment on column halodb.idf_drug_jp.drug_name_kana is
    'Full Kana representation of the drug name.';

comment on column halodb.idf_drug_jp.drug_name_kanji is
    'Full Kanji representation of the drug name.';

comment on column halodb.idf_drug_jp.entity_id is
    'The Tenant identifier owning the data.';

comment on column halodb.idf_drug_jp.generic_name_kana is
    'Kana representation of the generic drug name. If MAINTENANCE_FLAG is set to "C" and a target drug code exists, then also includes agent code.'
    ;

comment on column halodb.idf_drug_jp.generic_name_kanji is
    'Kanji representation of the generic drug name. For compound drugs, the name "Insurance Drug Encyclopedia" is used for reference.'
    ;

comment on column halodb.idf_drug_jp.last_modified_date is
    'The timestamp the record was last inserted/updated in the table.';

comment on column halodb.idf_drug_jp.loaded_timestamp is
    'The timestamp at which the data was imported from the load table.';

comment on column halodb.idf_drug_jp.maintenance_flag is
    'Accepts values A: New, B: Change, and C: Delete.';

comment on column halodb.idf_drug_jp.maintenance_seq is
    'Unique serial number assigned to each occurrence of a new record.';

comment on column halodb.idf_drug_jp.manufacturer_abbrev is
    'Abbreviated name of manufacturer.';

comment on column halodb.idf_drug_jp.manufacturer_code is
    'Unique, 5-digit code used to classify the manufacturer.';

comment on column halodb.idf_drug_jp.processed_timestamp is
    'The timestamp at which the data was consumed and processed into IDF_DRUG_COMBINED.';

comment on column halodb.idf_drug_jp.release_file_type is
    'Whether the data was loaded from an All, New, or Change file';

comment on column halodb.idf_drug_jp.release_version is
    'Year and Month of the IDF release file version.';

comment on column halodb.idf_drug_jp.standard_name_code is
    'Flag indicating whether entry is listed in standards such as the Japan Pharmacopeia.';

comment on column halodb.idf_drug_jp.usage_classification_1 is
    '1: Internal Herb, 4: Injection Herb, 6: External Herb, 8: Herbaceae Herb.';

comment on column halodb.idf_drug_jp.usage_classification_2 is
    'Kanji representation of internal and external "teeth" on the drug price standard.';

