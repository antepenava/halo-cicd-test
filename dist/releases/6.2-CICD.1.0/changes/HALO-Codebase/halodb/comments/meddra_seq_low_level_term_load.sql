-- liquibase formatted sql
-- changeset halodb:1764246567260 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\meddra_seq_low_level_term_load.sql
-- sqlcl_snapshot src/database/halodb/comments/meddra_seq_low_level_term_load.sql:null:be436714157234fa4bf2e204d4123865252b0def:create

comment on column halodb.meddra_seq_low_level_term_load.llt_action_code is
    'Indicates record was added, deleted, or modified.';

comment on column halodb.meddra_seq_low_level_term_load.llt_code is
    '8-digit code to identify the Lowest Level Term.';

comment on column halodb.meddra_seq_low_level_term_load.llt_costart_sym is
    'Symbol allocated by the COSTARTO? terminology.';

comment on column halodb.meddra_seq_low_level_term_load.llt_currency is
    'Indicates whether the Lowest Level Term is current or non-current.';

comment on column halodb.meddra_seq_low_level_term_load.llt_harts_code is
    'Code allocated by the HARTS? terminology.';

comment on column halodb.meddra_seq_low_level_term_load.llt_icd10_code is
    'Code allocated by the 10th Revision of theInternational Classification of Diseases, ICD-10?.';

comment on column halodb.meddra_seq_low_level_term_load.llt_icd9cm_code is
    'Code allocated by the 9th Revision of the International Classification of Diseases, Clinical Modification, ICD-9-CM?.';

comment on column halodb.meddra_seq_low_level_term_load.llt_icd9_code is
    'Code allocated by the 9th Revision of the International Classification of Diseases, ICD-9?.';

comment on column halodb.meddra_seq_low_level_term_load.llt_jart_code is
    'Code allocated by the J-ART terminology.';

comment on column halodb.meddra_seq_low_level_term_load.llt_mod_fld_num is
    'Indicates a field number for each field that is modified when the record contains an "M" in the action field of the record. Records that do not contain "M" in the action field will be left empty.'
    ;

comment on column halodb.meddra_seq_low_level_term_load.llt_name is
    'Full name of the Lowest Level Term.';

comment on column halodb.meddra_seq_low_level_term_load.llt_version_date is
    'Date when MedDRA version was released,dd;mm;yyyy.';

comment on column halodb.meddra_seq_low_level_term_load.llt_whoart_code is
    'Code allocated by the WHO-ARTO? terminology.';

comment on column halodb.meddra_seq_low_level_term_load.pt_code is
    '8-digit code to identify the Preferred Term.';

