-- liquibase formatted sql
-- changeset halodb:1764246566946 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\meddra_seq_hlt_pref_comp_load.sql
-- sqlcl_snapshot src/database/halodb/comments/meddra_seq_hlt_pref_comp_load.sql:null:00a5e90aded7ff875e148ad5ea4ea1b4bc006b72:create

comment on column halodb.meddra_seq_hlt_pref_comp_load.hlt_code is
    '8-digit code to identify the High Level Term';

comment on column halodb.meddra_seq_hlt_pref_comp_load.h_p_action_code is
    'Indicates record was added, deleted, or modified.';

comment on column halodb.meddra_seq_hlt_pref_comp_load.h_p_mod_fld_num is
    'Indicates a field number for each field that is modified when the record contains an "M" in the action field of the record. Records that do not contain "M" in the action field will be left empty.'
    ;

comment on column halodb.meddra_seq_hlt_pref_comp_load.h_p_version_date is
    'Date when MedDRA version was released,dd;mm;yyyy.';

comment on column halodb.meddra_seq_hlt_pref_comp_load.pt_code is
    '8-digit code to identify the Preferred Term';

