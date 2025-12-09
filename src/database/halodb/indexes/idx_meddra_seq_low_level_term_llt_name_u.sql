create index halodb.idx_meddra_seq_low_level_term_llt_name_u on
    halodb.meddra_seq_low_level_term ( upper(llt_name) );


-- sqlcl_snapshot {"hash":"0036557e18be792cc3deecf6ba201a67a9b045f0","type":"INDEX","name":"IDX_MEDDRA_SEQ_LOW_LEVEL_TERM_LLT_NAME_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_LOW_LEVEL_TERM_LLT_NAME_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_LOW_LEVEL_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"LLT_NAME\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}