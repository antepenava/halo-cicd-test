create index halodb.idx_gmdn_collection_x_collection_delete_log_entity_id on
    halodb.gmdn_collection_x_collection_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"7159203c8047356b2028020833985c6bd43a9185","type":"INDEX","name":"IDX_GMDN_COLLECTION_X_COLLECTION_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GMDN_COLLECTION_X_COLLECTION_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GMDN_COLLECTION_X_COLLECTION_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}