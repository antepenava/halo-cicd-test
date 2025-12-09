create index halodb.idx_gmdn_x_collection_delete_log_session_id on
    halodb.gmdn_x_collection_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"9eaaa6dbc1c978549b9c21ae2b605f1f2023aab7","type":"INDEX","name":"IDX_GMDN_X_COLLECTION_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GMDN_X_COLLECTION_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GMDN_X_COLLECTION_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}