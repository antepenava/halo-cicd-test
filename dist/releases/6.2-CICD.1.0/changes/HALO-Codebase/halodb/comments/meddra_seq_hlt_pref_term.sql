-- liquibase formatted sql
-- changeset halodb:1764246567000 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\meddra_seq_hlt_pref_term.sql
-- sqlcl_snapshot src/database/halodb/comments/meddra_seq_hlt_pref_term.sql:null:02489cc0b8f9f0611ccba3cc00e34cf71d4c8ba3:create

comment on column halodb.meddra_seq_hlt_pref_term.hlt_action_code is
    'Indicates record was added, deleted, or modified.';

comment on column halodb.meddra_seq_hlt_pref_term.hlt_code is
    '8-digit code to identify the High Level Group Term';

comment on column halodb.meddra_seq_hlt_pref_term.hlt_costart_sym is
    'Symbol allocated by the COSTART terminology';

comment on column halodb.meddra_seq_hlt_pref_term.hlt_harts_code is
    'Code allocated by the HARTS terminology';

comment on column halodb.meddra_seq_hlt_pref_term.hlt_icd10_code is
    'Code allocated by the 10th Revision of the International Classification of Diseases';

comment on column halodb.meddra_seq_hlt_pref_term.hlt_icd9cm_code is
    'Code allocated by the 9th Revision of the International Classification of Diseases, Clinical Modification';

comment on column halodb.meddra_seq_hlt_pref_term.hlt_icd9_code is
    'Code allocated by the 9th Revision of the International Classification of Diseases';

comment on column halodb.meddra_seq_hlt_pref_term.hlt_jart_code is
    'Code allocated by the J-ART terminology';

comment on column halodb.meddra_seq_hlt_pref_term.hlt_mod_fld_num is
    'Indicates a field number for each field that is modified when the record contains an "M" in the action field of the record. Records that do not contain "M" in the action field will be left empty.'
    ;

comment on column halodb.meddra_seq_hlt_pref_term.hlt_name is
    'Full name of the High Level Group Term';

comment on column halodb.meddra_seq_hlt_pref_term.hlt_version_date is
    'Date when MedDRA version was released,dd;mm;yyyy.';

comment on column halodb.meddra_seq_hlt_pref_term.hlt_whoart_code is
    'Code allocated by the WHO-ART terminology';

