create index halodb.idx_gom_notifications_delete_log_session_id on
    halodb.gom_notifications_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"0ae4c87ca10dfe1315ec100deeb28fc3b6c9684f","type":"INDEX","name":"IDX_GOM_NOTIFICATIONS_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_NOTIFICATIONS_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_NOTIFICATIONS_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}