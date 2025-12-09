create index halodb.idx_meddra_hierarchy_language_code on
    halodb.meddra_hierarchy (
        language_code
    );


-- sqlcl_snapshot {"hash":"b5c852c08b92180c5cd8db28393567ad8fe1db3f","type":"INDEX","name":"IDX_MEDDRA_HIERARCHY_LANGUAGE_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_HIERARCHY_LANGUAGE_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_HIERARCHY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}