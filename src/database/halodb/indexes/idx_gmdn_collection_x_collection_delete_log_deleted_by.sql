create index halodb.idx_gmdn_collection_x_collection_delete_log_deleted_by on
    halodb.gmdn_collection_x_collection_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"016a9a56ba7aa7fe4e18858ddc6490e773b91f12","type":"INDEX","name":"IDX_GMDN_COLLECTION_X_COLLECTION_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GMDN_COLLECTION_X_COLLECTION_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GMDN_COLLECTION_X_COLLECTION_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}