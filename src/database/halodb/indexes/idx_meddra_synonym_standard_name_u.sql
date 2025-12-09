create index halodb.idx_meddra_synonym_standard_name_u on
    halodb.meddra_synonym ( upper(standard_name) );


-- sqlcl_snapshot {"hash":"1620e1daa773a80620eaf085dc72c563df5dfdf1","type":"INDEX","name":"IDX_MEDDRA_SYNONYM_STANDARD_NAME_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SYNONYM_STANDARD_NAME_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SYNONYM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"STANDARD_NAME\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}