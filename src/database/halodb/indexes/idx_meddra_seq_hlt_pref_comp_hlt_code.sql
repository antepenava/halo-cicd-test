create index halodb.idx_meddra_seq_hlt_pref_comp_hlt_code on
    halodb.meddra_seq_hlt_pref_comp (
        hlt_code
    );


-- sqlcl_snapshot {"hash":"dca3b0b4432a664369d7478a90f52eedebf5b91c","type":"INDEX","name":"IDX_MEDDRA_SEQ_HLT_PREF_COMP_HLT_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HLT_PREF_COMP_HLT_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HLT_PREF_COMP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HLT_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}