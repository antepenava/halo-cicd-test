create index halodb.idx_meddra_release_language_name on
    halodb.meddra_release (
        language_name
    );


-- sqlcl_snapshot {"hash":"926d82ec5b4bd940fc7e47ad19151b55b97ca903","type":"INDEX","name":"IDX_MEDDRA_RELEASE_LANGUAGE_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_RELEASE_LANGUAGE_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_RELEASE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}