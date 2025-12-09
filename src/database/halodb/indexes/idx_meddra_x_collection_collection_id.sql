create index halodb.idx_meddra_x_collection_collection_id on
    halodb.meddra_x_collection (
        collection_id
    );


-- sqlcl_snapshot {"hash":"ef9e07b12a9543b6f9ceabf54fb461661af870c5","type":"INDEX","name":"IDX_MEDDRA_X_COLLECTION_COLLECTION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_X_COLLECTION_COLLECTION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_X_COLLECTION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>COLLECTION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}