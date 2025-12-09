create index halodb.idx_meddra_history_term_type_u on
    halodb.meddra_history ( upper(term_type) );


-- sqlcl_snapshot {"hash":"9a0cafb86fd18d8e490d78be21405130a6d436f1","type":"INDEX","name":"IDX_MEDDRA_HISTORY_TERM_TYPE_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_HISTORY_TERM_TYPE_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_HISTORY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"TERM_TYPE\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}