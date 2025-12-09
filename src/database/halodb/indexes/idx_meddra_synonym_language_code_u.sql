create index halodb.idx_meddra_synonym_language_code_u on
    halodb.meddra_synonym ( upper(language_code) );


-- sqlcl_snapshot {"hash":"9adccf05fbd371b6075ee5eab84f8b475b7c5a17","type":"INDEX","name":"IDX_MEDDRA_SYNONYM_LANGUAGE_CODE_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SYNONYM_LANGUAGE_CODE_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SYNONYM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"LANGUAGE_CODE\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}