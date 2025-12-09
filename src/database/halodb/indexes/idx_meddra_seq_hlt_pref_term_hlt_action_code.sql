create index halodb.idx_meddra_seq_hlt_pref_term_hlt_action_code on
    halodb.meddra_seq_hlt_pref_term (
        hlt_action_code
    );


-- sqlcl_snapshot {"hash":"4d927a57c087b5cd021ef66e9422ca23ec619703","type":"INDEX","name":"IDX_MEDDRA_SEQ_HLT_PREF_TERM_HLT_ACTION_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HLT_PREF_TERM_HLT_ACTION_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HLT_PREF_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HLT_ACTION_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}