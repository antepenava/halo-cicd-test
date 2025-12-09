comment on column halodb.meddra_seq_hlgt_hlt_comp_load.hlgt_code is
    '8-digit code to identify the High Level Group Term';

comment on column halodb.meddra_seq_hlgt_hlt_comp_load.hlt_code is
    '8-digit code to identify the High Level Term';

comment on column halodb.meddra_seq_hlgt_hlt_comp_load.h_h_action_code is
    'Indicates record was added, deleted, or modified.';

comment on column halodb.meddra_seq_hlgt_hlt_comp_load.h_h_mod_fld_num is
    'Indicates a field number for each field that is modified when the record contains an "M" in the action field of the record. Records that do not contain "M" in the action field will be left empty.'
    ;

comment on column halodb.meddra_seq_hlgt_hlt_comp_load.h_h_version_date is
    'Date when MedDRA version was released, dd;mm;yyyy.';


-- sqlcl_snapshot {"hash":"58b54ab6dafa4d0cee53c33fb4dc75ec50847359","type":"COMMENT","name":"meddra_seq_hlgt_hlt_comp_load","schemaName":"halodb","sxml":""}