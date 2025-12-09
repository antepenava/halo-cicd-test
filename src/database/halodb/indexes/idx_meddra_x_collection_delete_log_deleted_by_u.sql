create index halodb.idx_meddra_x_collection_delete_log_deleted_by_u on
    halodb.meddra_x_collection_delete_log ( upper(deleted_by) );


-- sqlcl_snapshot {"hash":"4e5f28739f084f06ee9fe38304fb2315ac3c51a9","type":"INDEX","name":"IDX_MEDDRA_X_COLLECTION_DELETE_LOG_DELETED_BY_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_X_COLLECTION_DELETE_LOG_DELETED_BY_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_X_COLLECTION_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"DELETED_BY\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}