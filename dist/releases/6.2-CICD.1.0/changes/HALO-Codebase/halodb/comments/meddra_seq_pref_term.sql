-- liquibase formatted sql
-- changeset halodb:1764246567314 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\meddra_seq_pref_term.sql
-- sqlcl_snapshot src/database/halodb/comments/meddra_seq_pref_term.sql:null:15e8085b2d7b52cb8bd54b885f539d65f8b39d56:create

comment on column halodb.meddra_seq_pref_term.pt_action_code is
    'Indicates record was added, deleted, or modified';

comment on column halodb.meddra_seq_pref_term.pt_code is
    '8-digit code to identify the Preferred Term';

comment on column halodb.meddra_seq_pref_term.pt_costart_sym is
    'Symbol allocated by the COSTART terminology';

comment on column halodb.meddra_seq_pref_term.pt_harts_code is
    'Code allocated by the HARTS terminology';

comment on column halodb.meddra_seq_pref_term.pt_icd10_code is
    'Code allocated by the 10th Revision of the International Classification of Diseases';

comment on column halodb.meddra_seq_pref_term.pt_icd9cm_code is
    'Code allocated by the 9th Revision of the International Classification of Diseases, Clinical Modification';

comment on column halodb.meddra_seq_pref_term.pt_icd9_code is
    'Code allocated by the 9th Revision of the International Classification of Diseases';

comment on column halodb.meddra_seq_pref_term.pt_jart_code is
    'Code allocated by the J-ART terminology';

comment on column halodb.meddra_seq_pref_term.pt_mod_fld_num is
    'Indicates a field number for each field that is modified when the record contains an "M" in the action field of the record. Records that do not contain "M" in the action field will be left empty.'
    ;

comment on column halodb.meddra_seq_pref_term.pt_name is
    'Full name of the Preferred Term';

comment on column halodb.meddra_seq_pref_term.pt_soc_code is
    'The primary System Organ Class to which the Preferred Term is linked ';

comment on column halodb.meddra_seq_pref_term.pt_version_date is
    'Date when MedDRA version was released,dd;mm;yyyy.';

comment on column halodb.meddra_seq_pref_term.pt_whoart_code is
    'Code allocated by the WHO-ART terminology';

