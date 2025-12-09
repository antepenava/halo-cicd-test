create index halodb.idx_meddra_history_term_addition_version_u on
    halodb.meddra_history ( upper(term_addition_version) );


-- sqlcl_snapshot {"hash":"bb0544e07c83d5ec03a9070cfdebab246a3460aa","type":"INDEX","name":"IDX_MEDDRA_HISTORY_TERM_ADDITION_VERSION_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_HISTORY_TERM_ADDITION_VERSION_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_HISTORY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"TERM_ADDITION_VERSION\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}