create index halodb.idx_gom_collection_x_prd_flat_delete_log_deleted_timestamp on
    halodb.gom_collection_x_prd_flat_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"a9864f71c404116a0a1076dc91853c63b50cec65","type":"INDEX","name":"IDX_GOM_COLLECTION_X_PRD_FLAT_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_COLLECTION_X_PRD_FLAT_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_COLLECTION_X_PRD_FLAT_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}