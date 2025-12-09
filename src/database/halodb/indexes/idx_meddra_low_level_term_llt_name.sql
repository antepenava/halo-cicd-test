create index halodb.idx_meddra_low_level_term_llt_name on
    halodb.meddra_low_level_term (
        llt_name
    );


-- sqlcl_snapshot {"hash":"df63f0ef1ee00810758d9f3bd97d65a2c7b4e1b3","type":"INDEX","name":"IDX_MEDDRA_LOW_LEVEL_TERM_LLT_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_LOW_LEVEL_TERM_LLT_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_LOW_LEVEL_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LLT_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}