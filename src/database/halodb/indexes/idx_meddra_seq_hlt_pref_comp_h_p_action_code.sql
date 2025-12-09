create index halodb.idx_meddra_seq_hlt_pref_comp_h_p_action_code on
    halodb.meddra_seq_hlt_pref_comp (
        h_p_action_code
    );


-- sqlcl_snapshot {"hash":"62ffff1fbac6c2a1718f4bb97feded4327de3480","type":"INDEX","name":"IDX_MEDDRA_SEQ_HLT_PREF_COMP_H_P_ACTION_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HLT_PREF_COMP_H_P_ACTION_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HLT_PREF_COMP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>H_P_ACTION_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}