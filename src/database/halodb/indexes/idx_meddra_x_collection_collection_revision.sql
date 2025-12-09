create index halodb.idx_meddra_x_collection_collection_revision on
    halodb.meddra_x_collection (
        collection_revision
    );


-- sqlcl_snapshot {"hash":"1a82c88fbff5a3da2c128e9088b0fae66bcdd7c4","type":"INDEX","name":"IDX_MEDDRA_X_COLLECTION_COLLECTION_REVISION","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_X_COLLECTION_COLLECTION_REVISION</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_X_COLLECTION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>COLLECTION_REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}