create index halodb.idx_meddra_seq_hlgt_pref_term_hlgt_action_code on
    halodb.meddra_seq_hlgt_pref_term (
        hlgt_action_code
    );


-- sqlcl_snapshot {"hash":"2380da83efbc97314de61324f44a76916710b994","type":"INDEX","name":"IDX_MEDDRA_SEQ_HLGT_PREF_TERM_HLGT_ACTION_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HLGT_PREF_TERM_HLGT_ACTION_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HLGT_PREF_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HLGT_ACTION_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}