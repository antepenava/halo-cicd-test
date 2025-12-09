create index halodb.idx_meddra_release_language_name_u on
    halodb.meddra_release ( upper(language_name) );


-- sqlcl_snapshot {"hash":"da220ceae8c1c23ee0be81845e1ec65db1910bfd","type":"INDEX","name":"IDX_MEDDRA_RELEASE_LANGUAGE_NAME_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_RELEASE_LANGUAGE_NAME_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_RELEASE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"LANGUAGE_NAME\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}