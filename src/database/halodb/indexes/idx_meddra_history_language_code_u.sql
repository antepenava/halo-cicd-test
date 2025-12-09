create index halodb.idx_meddra_history_language_code_u on
    halodb.meddra_history ( upper(language_code) );


-- sqlcl_snapshot {"hash":"771ec86cef366668c6e9d70cfdd3a5a39a63cc9a","type":"INDEX","name":"IDX_MEDDRA_HISTORY_LANGUAGE_CODE_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_HISTORY_LANGUAGE_CODE_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_HISTORY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"LANGUAGE_CODE\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}