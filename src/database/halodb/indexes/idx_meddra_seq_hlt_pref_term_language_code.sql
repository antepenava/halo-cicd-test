create index halodb.idx_meddra_seq_hlt_pref_term_language_code on
    halodb.meddra_seq_hlt_pref_term (
        language_code
    );


-- sqlcl_snapshot {"hash":"917064297ac53697b80b7f5e94a7ea9e187833fa","type":"INDEX","name":"IDX_MEDDRA_SEQ_HLT_PREF_TERM_LANGUAGE_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HLT_PREF_TERM_LANGUAGE_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HLT_PREF_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}