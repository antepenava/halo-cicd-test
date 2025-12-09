-- liquibase formatted sql
-- changeset halodb:1764246567359 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\meddra_seq_pref_term_load.sql
-- sqlcl_snapshot src/database/halodb/comments/meddra_seq_pref_term_load.sql:null:5641b77466a88d2c75af33beb29981d2375eadd7:create

comment on column halodb.meddra_seq_pref_term_load.pt_action_code is
    'Indicates record was added, deleted, or modified';

comment on column halodb.meddra_seq_pref_term_load.pt_code is
    '8-digit code to identify the Preferred Term';

comment on column halodb.meddra_seq_pref_term_load.pt_costart_sym is
    'Symbol allocated by the COSTART terminology';

comment on column halodb.meddra_seq_pref_term_load.pt_harts_code is
    'Code allocated by the HARTS terminology';

comment on column halodb.meddra_seq_pref_term_load.pt_icd10_code is
    'Code allocated by the 10th Revision of the International Classification of Diseases';

comment on column halodb.meddra_seq_pref_term_load.pt_icd9cm_code is
    'Code allocated by the 9th Revision of the International Classification of Diseases, Clinical Modification';

comment on column halodb.meddra_seq_pref_term_load.pt_icd9_code is
    'Code allocated by the 9th Revision of the International Classification of Diseases';

comment on column halodb.meddra_seq_pref_term_load.pt_jart_code is
    'Code allocated by the J-ART terminology';

comment on column halodb.meddra_seq_pref_term_load.pt_mod_fld_num is
    'Indicates a field number for each field that is modified when the record contains an "M" in the action field of the record. Records that do not contain "M" in the action field will be left empty.'
    ;

comment on column halodb.meddra_seq_pref_term_load.pt_name is
    'Full name of the Preferred Term';

comment on column halodb.meddra_seq_pref_term_load.pt_soc_code is
    'The primary System Organ Class to which the Preferred Term is linked ';

comment on column halodb.meddra_seq_pref_term_load.pt_version_date is
    'Date when MedDRA version was released,dd;mm;yyyy.';

comment on column halodb.meddra_seq_pref_term_load.pt_whoart_code is
    'Code allocated by the WHO-ART terminology';

