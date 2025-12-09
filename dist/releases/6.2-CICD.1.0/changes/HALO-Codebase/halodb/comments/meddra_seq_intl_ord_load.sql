-- liquibase formatted sql
-- changeset halodb:1764246567145 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\meddra_seq_intl_ord_load.sql
-- sqlcl_snapshot src/database/halodb/comments/meddra_seq_intl_ord_load.sql:null:60b8e2b534232dc708ff719df9b3ce2f54df16ed:create

comment on column halodb.meddra_seq_intl_ord_load.intl_ord_action_code is
    'Indicates record was added, deleted, or modified.';

comment on column halodb.meddra_seq_intl_ord_load.intl_ord_code is
    'Serial code for international System Organ Class sort order';

comment on column halodb.meddra_seq_intl_ord_load.intl_ord_mod_fld_num is
    'Indicates a field number for each field that is modified when the record contains an "M" in the action field of the record. Records that do not contain "M" in the action field will be left empty.'
    ;

comment on column halodb.meddra_seq_intl_ord_load.intl_ord_version_date is
    'Date when MedDRA version was released, dd;mm;yyyy.';

comment on column halodb.meddra_seq_intl_ord_load.soc_code is
    '8-digit code to identify the System Organ Class';

