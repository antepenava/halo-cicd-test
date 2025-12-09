create index halodb.idx_term_level_x_collection_delete_log_entity_id on
    halodb.term_level_x_collection_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"fd9c1af19dae7b75f9e31130a58119bee802420f","type":"INDEX","name":"IDX_TERM_LEVEL_X_COLLECTION_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_TERM_LEVEL_X_COLLECTION_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>TERM_LEVEL_X_COLLECTION_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}