-- liquibase formatted sql
-- changeset halodb:1764246566806 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\meddra_seq_hlgt_pref_term.sql
-- sqlcl_snapshot src/database/halodb/comments/meddra_seq_hlgt_pref_term.sql:null:b52a2db116ce0cbcd605058fc18762c31959a4aa:create

comment on column halodb.meddra_seq_hlgt_pref_term.hlgt_action_code is
    'Indicates record was added, deleted, or modified.';

comment on column halodb.meddra_seq_hlgt_pref_term.hlgt_code is
    '8-digit code to identify the High Level Group Term';

comment on column halodb.meddra_seq_hlgt_pref_term.hlgt_costart_sym is
    'Symbol allocated by the COSTART terminology';

comment on column halodb.meddra_seq_hlgt_pref_term.hlgt_harts_code is
    'Code allocated by the HARTS terminology';

comment on column halodb.meddra_seq_hlgt_pref_term.hlgt_icd10_code is
    'Code allocated by the 10th Revision of the International Classification of Diseases';

comment on column halodb.meddra_seq_hlgt_pref_term.hlgt_icd9cm_code is
    'Code allocated by the 9th Revision of the International Classification of Diseases, Clinical Modification';

comment on column halodb.meddra_seq_hlgt_pref_term.hlgt_icd9_code is
    'Code allocated by the 9th Revision of the International Classification of Diseases';

comment on column halodb.meddra_seq_hlgt_pref_term.hlgt_jart_code is
    'Code allocated by the J-ART terminology';

comment on column halodb.meddra_seq_hlgt_pref_term.hlgt_mod_fld_num is
    'Indicates a field number for each field that is modified when the record contains an "M" in the action field of the record. Records that do not contain "M" in the action field will be left empty.'
    ;

comment on column halodb.meddra_seq_hlgt_pref_term.hlgt_name is
    'Full name of the High Level Group Term';

comment on column halodb.meddra_seq_hlgt_pref_term.hlgt_version_date is
    'Date when MedDRA version was released,dd;mm;yyyy.';

comment on column halodb.meddra_seq_hlgt_pref_term.hlgt_whoart_code is
    'Code allocated by the WHO-ART terminology';

