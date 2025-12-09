-- liquibase formatted sql
-- changeset halodb:1764246566630 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\meddra_seq_hierarchy.sql
-- sqlcl_snapshot src/database/halodb/comments/meddra_seq_hierarchy.sql:null:a12fe1511ef7db37a23ee77c670ca7816952a8eb:create

comment on column halodb.meddra_seq_hierarchy.hlgt_code is
    '8-digit code to identify the High Level Group Term';

comment on column halodb.meddra_seq_hierarchy.hlgt_name is
    'Full name of the High Level Group Term';

comment on column halodb.meddra_seq_hierarchy.hlt_code is
    '8-digit code to identify the High Level Term';

comment on column halodb.meddra_seq_hierarchy.hlt_name is
    'Full name of the High Level Term';

comment on column halodb.meddra_seq_hierarchy.md_action_code is
    'Indicates record was added, deleted, or modified.';

comment on column halodb.meddra_seq_hierarchy.md_mod_fld_num is
    'Indicates a field number for each field that is modified when the record contains an "M" in the action field of the record. Records that do not contain "M" in the action field will be left empty.'
    ;

comment on column halodb.meddra_seq_hierarchy.md_version_date is
    'Date when MedDRA version was released, dd;mm;yyyy.';

comment on column halodb.meddra_seq_hierarchy.primary_soc_flag is
    'Flag set to Y;N to indicate Primary SOC';

comment on column halodb.meddra_seq_hierarchy.pt_code is
    '8-digit code to identify the Preferred Term';

comment on column halodb.meddra_seq_hierarchy.pt_name is
    'Full name of the Preferred Term';

comment on column halodb.meddra_seq_hierarchy.pt_soc_code is
    'The primary System Organ Class to which the Preferred Term is linked';

comment on column halodb.meddra_seq_hierarchy.soc_abbrev is
    'System Organ Class abbreviation';

comment on column halodb.meddra_seq_hierarchy.soc_code is
    '8-digit code to identify the System Organ Class';

comment on column halodb.meddra_seq_hierarchy.soc_name is
    'Full name of the System Organ Class';

