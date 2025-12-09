create index halodb.idx_gmdn_collection_x_collection_delete_log_deleted_timestamp on
    halodb.gmdn_collection_x_collection_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"de53424a1c12d0991c9cb755c11b8b2d7202902a","type":"INDEX","name":"IDX_GMDN_COLLECTION_X_COLLECTION_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GMDN_COLLECTION_X_COLLECTION_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GMDN_COLLECTION_X_COLLECTION_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}