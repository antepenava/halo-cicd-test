create index halodb.idx_meddra_low_level_term_llt_currency_u on
    halodb.meddra_low_level_term ( upper(llt_currency) );


-- sqlcl_snapshot {"hash":"8b42d5db38282ddbca4a90b12e7dafa2596fc9a7","type":"INDEX","name":"IDX_MEDDRA_LOW_LEVEL_TERM_LLT_CURRENCY_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_LOW_LEVEL_TERM_LLT_CURRENCY_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_LOW_LEVEL_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"LLT_CURRENCY\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}