create index halodb.idx_meddra_seq_hlgt_pref_term_hlgt_name_u on
    halodb.meddra_seq_hlgt_pref_term ( upper(hlgt_name) );


-- sqlcl_snapshot {"hash":"f9a42b15c09f81771c29986f483a98aa0622073f","type":"INDEX","name":"IDX_MEDDRA_SEQ_HLGT_PREF_TERM_HLGT_NAME_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HLGT_PREF_TERM_HLGT_NAME_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HLGT_PREF_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"HLGT_NAME\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}