-- liquibase formatted sql
-- changeset halodb:1764324990372 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\idf_drug_jp_load.sql
-- sqlcl_snapshot src/database/halodb/comments/idf_drug_jp_load.sql:null:3817761b90987277b50b5df78afc340ae8bbcc49:create

comment on column halodb.idf_drug_jp_load.drug_classification is
    '1 or Null. Describes whether idiomatic terms, i.e. abbreviations, may be used when reporting.';

comment on column halodb.idf_drug_jp_load.drug_code is
    'PK; 1~9 Byte alpha-numeric characters.';

comment on column halodb.idf_drug_jp_load.drug_code_category_1 is
    'Flag represents separate drug codes established for drugs with same ingredients, homologous drug class, and drug name depending on differences in dosage form and specification.'
    ;

comment on column halodb.idf_drug_jp_load.drug_code_category_2 is
    'Represents the number of digits of the drug code in the record.';

comment on column halodb.idf_drug_jp_load.drug_name_kana is
    'Full Kana representation of the drug name.';

comment on column halodb.idf_drug_jp_load.drug_name_kanji is
    'Full Kanji representation of the drug name.';

comment on column halodb.idf_drug_jp_load.entity_id is
    'The Tenant identifier owning the data.';

comment on column halodb.idf_drug_jp_load.generic_name_kana is
    'Kana representation of the generic drug name. If MAINTENANCE_FLAG is set to "C" and a target drug code exists, then also includes agent code.'
    ;

comment on column halodb.idf_drug_jp_load.generic_name_kanji is
    'Kanji representation of the generic drug name. For compound drugs, the name "Insurance Drug Encyclopedia" is used for reference.'
    ;

comment on column halodb.idf_drug_jp_load.last_modified_date is
    'The timestamp the record was last inserted/updated in the table.';

comment on column halodb.idf_drug_jp_load.loaded_timestamp is
    'The timestamp at which the data was imported from the load table.';

comment on column halodb.idf_drug_jp_load.maintenance_flag is
    'Accepts values A: New, B: Change, and C: Delete.';

comment on column halodb.idf_drug_jp_load.maintenance_seq is
    'Unique serial number assigned to each occurrence of a new record.';

comment on column halodb.idf_drug_jp_load.manufacturer_abbrev is
    'Abbreviated name of manufacturer.';

comment on column halodb.idf_drug_jp_load.manufacturer_code is
    'Unique, 5-digit code used to classify the manufacturer.';

comment on column halodb.idf_drug_jp_load.release_file_type is
    'Whether the data was loaded from an All, New, or Change file';

comment on column halodb.idf_drug_jp_load.release_version is
    'Year and Month of the IDF release file version.';

comment on column halodb.idf_drug_jp_load.standard_name_code is
    'Flag indicating whether entry is listed in standards such as the Japan Pharmacopeia.';

comment on column halodb.idf_drug_jp_load.usage_classification_1 is
    '1: Internal Herb, 4: Injection Herb, 6: External Herb, 8: Herbaceae Herb.';

comment on column halodb.idf_drug_jp_load.usage_classification_2 is
    'Kanji representation of internal and external "teeth" on the drug price standard.';

