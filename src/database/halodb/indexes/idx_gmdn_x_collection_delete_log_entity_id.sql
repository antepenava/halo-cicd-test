create index halodb.idx_gmdn_x_collection_delete_log_entity_id on
    halodb.gmdn_x_collection_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"657159c2329f95068a96552c2f3947828e4ab79e","type":"INDEX","name":"IDX_GMDN_X_COLLECTION_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GMDN_X_COLLECTION_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GMDN_X_COLLECTION_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}