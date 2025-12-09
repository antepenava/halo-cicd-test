-- liquibase formatted sql
-- changeset halodb:1764246567539 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\meddra_seq_soc_term_load.sql
-- sqlcl_snapshot src/database/halodb/comments/meddra_seq_soc_term_load.sql:null:ef6fdede35d32b8b7e8105e112e97271d3c11654:create

comment on column halodb.meddra_seq_soc_term_load.soc_abbrev is
    'System Organ Class abbreviation';

comment on column halodb.meddra_seq_soc_term_load.soc_action_code is
    'Indicates record was added, deleted, or modified.';

comment on column halodb.meddra_seq_soc_term_load.soc_code is
    '8-digit code to identify the System Organ Class';

comment on column halodb.meddra_seq_soc_term_load.soc_costart_sym is
    'Symbol allocated by the COSTART terminology';

comment on column halodb.meddra_seq_soc_term_load.soc_harts_code is
    'Code allocated by the HARTS terminology';

comment on column halodb.meddra_seq_soc_term_load.soc_icd10_code is
    'Code allocated by the 10th Revision of the International Classification of Diseases';

comment on column halodb.meddra_seq_soc_term_load.soc_icd9cm_code is
    'Code allocated by the 9th Revision of the International Classification of Diseases, Clinical Modification';

comment on column halodb.meddra_seq_soc_term_load.soc_icd9_code is
    'Code allocated by the 9th Revision of the International Classification of Diseases';

comment on column halodb.meddra_seq_soc_term_load.soc_jart_code is
    'Code allocated by the J-ART terminology';

comment on column halodb.meddra_seq_soc_term_load.soc_mod_fld_num is
    'Indicates a field number for each field that is modified when the record contains an "M" in the action field of the record. Records that do not contain "M" in the action field will be left empty.'
    ;

comment on column halodb.meddra_seq_soc_term_load.soc_name is
    'Full name of the System Organ Class';

comment on column halodb.meddra_seq_soc_term_load.soc_version_date is
    'Date when MedDRA version was released, dd;mm;yyyy.';

comment on column halodb.meddra_seq_soc_term_load.soc_whoart_code is
    'Code allocated by the WHO-ART terminology';

