create index halodb.idx_meddra_tree_language_code on
    halodb.meddra_tree (
        language_code
    );


-- sqlcl_snapshot {"hash":"a3e57a101ccb3f7903706e4dd60c9020a87776f8","type":"INDEX","name":"IDX_MEDDRA_TREE_LANGUAGE_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_TREE_LANGUAGE_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_TREE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}