create index halodb.idx_meddra_x_collection_delete_log_deleted_timestamp on
    halodb.meddra_x_collection_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"f4604a03e535777864e882420ff39df4f42110ca","type":"INDEX","name":"IDX_MEDDRA_X_COLLECTION_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_X_COLLECTION_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_X_COLLECTION_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}