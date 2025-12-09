-- liquibase formatted sql
-- changeset halodb:1764246566725 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\meddra_seq_hlgt_hlt_comp.sql
-- sqlcl_snapshot src/database/halodb/comments/meddra_seq_hlgt_hlt_comp.sql:null:858aced381b1fddc5fb2989030f893b23b013666:create

comment on column halodb.meddra_seq_hlgt_hlt_comp.hlgt_code is
    '8-digit code to identify the High Level Group Term';

comment on column halodb.meddra_seq_hlgt_hlt_comp.hlt_code is
    '8-digit code to identify the High Level Term';

comment on column halodb.meddra_seq_hlgt_hlt_comp.h_h_action_code is
    'Indicates record was added, deleted, or modified.';

comment on column halodb.meddra_seq_hlgt_hlt_comp.h_h_mod_fld_num is
    'Indicates a field number for each field that is modified when the record contains an "M" in the action field of the record. Records that do not contain "M" in the action field will be left empty.'
    ;

comment on column halodb.meddra_seq_hlgt_hlt_comp.h_h_version_date is
    'Date when MedDRA version was released, dd;mm;yyyy.';

