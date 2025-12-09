comment on column halodb.meddra_seq_soc_hlgt_comp_load.hlgt_code is
    '8-digit code to identify the High Level Group Term';

comment on column halodb.meddra_seq_soc_hlgt_comp_load.soc_code is
    '8-digit code to identify the System Organ Class';

comment on column halodb.meddra_seq_soc_hlgt_comp_load.s_h_action_code is
    'Indicates record was added, deleted, or modified';

comment on column halodb.meddra_seq_soc_hlgt_comp_load.s_h_mod_fld_num is
    'Indicates a field number for each field that is modified when the record contains an "M" in the action field of the record. Records that do not contain "M" in the action field will be left empty'
    ;

comment on column halodb.meddra_seq_soc_hlgt_comp_load.s_h_version_date is
    'Date when MedDRA version was released, dd;mm;yyyy';


-- sqlcl_snapshot {"hash":"b8e0f65ee9dbc197814dfa7bf472bf07917fec0f","type":"COMMENT","name":"meddra_seq_soc_hlgt_comp_load","schemaName":"halodb","sxml":""}