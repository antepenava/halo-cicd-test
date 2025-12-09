create index halodb.idx_meddra_seq_pref_term_pt_name_u on
    halodb.meddra_seq_pref_term ( upper(pt_name) );


-- sqlcl_snapshot {"hash":"d26f71f3205fc0d89e3dc2c3c541699a384b4ad3","type":"INDEX","name":"IDX_MEDDRA_SEQ_PREF_TERM_PT_NAME_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_PREF_TERM_PT_NAME_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_PREF_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"PT_NAME\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}