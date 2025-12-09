create index halodb.idx_gmdnct_x_collection_entity_id on
    halodb.gmdnct_x_collection (
        entity_id
    );


-- sqlcl_snapshot {"hash":"a0c6e3e48908d18bb1afeff89f6a68846e241cea","type":"INDEX","name":"IDX_GMDNCT_X_COLLECTION_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GMDNCT_X_COLLECTION_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GMDNCT_X_COLLECTION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}