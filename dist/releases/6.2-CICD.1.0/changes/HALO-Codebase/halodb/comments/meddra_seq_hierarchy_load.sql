-- liquibase formatted sql
-- changeset halodb:1764246566687 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\meddra_seq_hierarchy_load.sql
-- sqlcl_snapshot src/database/halodb/comments/meddra_seq_hierarchy_load.sql:null:d37dafb771014b894be740b585cd0ed52bb06e79:create

comment on column halodb.meddra_seq_hierarchy_load.hlgt_code is
    '8-digit code to identify the High Level Group Term';

comment on column halodb.meddra_seq_hierarchy_load.hlgt_name is
    'Full name of the High Level Group Term';

comment on column halodb.meddra_seq_hierarchy_load.hlt_code is
    '8-digit code to identify the High Level Term';

comment on column halodb.meddra_seq_hierarchy_load.hlt_name is
    'Full name of the High Level Term';

comment on column halodb.meddra_seq_hierarchy_load.md_action_code is
    'Indicates record was added, deleted, or modified.';

comment on column halodb.meddra_seq_hierarchy_load.md_mod_fld_num is
    'Indicates a field number for each field that is modified when the record contains an "M" in the action field of the record. Records that do not contain "M" in the action field will be left empty.'
    ;

comment on column halodb.meddra_seq_hierarchy_load.md_version_date is
    'Date when MedDRA version was released, dd;mm;yyyy.';

comment on column halodb.meddra_seq_hierarchy_load.primary_soc_flag is
    'Flag set to Y;N to indicate Primary SOC';

comment on column halodb.meddra_seq_hierarchy_load.pt_code is
    '8-digit code to identify the Preferred Term';

comment on column halodb.meddra_seq_hierarchy_load.pt_name is
    'Full name of the Preferred Term';

comment on column halodb.meddra_seq_hierarchy_load.pt_soc_code is
    'The primary System Organ Class to which the Preferred Term is linked';

comment on column halodb.meddra_seq_hierarchy_load.soc_abbrev is
    'System Organ Class abbreviation';

comment on column halodb.meddra_seq_hierarchy_load.soc_code is
    '8-digit code to identify the System Organ Class';

comment on column halodb.meddra_seq_hierarchy_load.soc_name is
    'Full name of the System Organ Class';

