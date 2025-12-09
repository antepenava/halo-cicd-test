create index halodb.idx_gmdn_collection_x_collection_delete_log_session_id on
    halodb.gmdn_collection_x_collection_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"255be5a858273a8d819b43636b2556f18d89c5cb","type":"INDEX","name":"IDX_GMDN_COLLECTION_X_COLLECTION_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GMDN_COLLECTION_X_COLLECTION_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GMDN_COLLECTION_X_COLLECTION_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}