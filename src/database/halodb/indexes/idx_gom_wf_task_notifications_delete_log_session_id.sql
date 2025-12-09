create index halodb.idx_gom_wf_task_notifications_delete_log_session_id on
    halodb.gom_wf_task_notifications_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"01ae85fc3bcb488dfa0369655fc25292dd362c43","type":"INDEX","name":"IDX_GOM_WF_TASK_NOTIFICATIONS_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_WF_TASK_NOTIFICATIONS_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_WF_TASK_NOTIFICATIONS_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}