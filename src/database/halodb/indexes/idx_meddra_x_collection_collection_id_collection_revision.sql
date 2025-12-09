create index halodb.idx_meddra_x_collection_collection_id_collection_revision on
    halodb.meddra_x_collection (
        collection_id,
        collection_revision
    );


-- sqlcl_snapshot {"hash":"07caa8b6b909336e9080212b931b635790311fc1","type":"INDEX","name":"IDX_MEDDRA_X_COLLECTION_COLLECTION_ID_COLLECTION_REVISION","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_X_COLLECTION_COLLECTION_ID_COLLECTION_REVISION</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_X_COLLECTION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>COLLECTION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>COLLECTION_REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}