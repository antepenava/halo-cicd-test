create index halodb.idx_meddra_synonym_synonym_name_u on
    halodb.meddra_synonym ( upper(synonym_name) );


-- sqlcl_snapshot {"hash":"a102e4c32994cb28be0d3c3b3eade6379b00b138","type":"INDEX","name":"IDX_MEDDRA_SYNONYM_SYNONYM_NAME_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SYNONYM_SYNONYM_NAME_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SYNONYM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"SYNONYM_NAME\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}