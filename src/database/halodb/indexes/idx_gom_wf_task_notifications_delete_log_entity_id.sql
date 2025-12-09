create index halodb.idx_gom_wf_task_notifications_delete_log_entity_id on
    halodb.gom_wf_task_notifications_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"605e53c38f9cf8334e0bf22008d0c2ebe25ea3bf","type":"INDEX","name":"IDX_GOM_WF_TASK_NOTIFICATIONS_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_WF_TASK_NOTIFICATIONS_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_WF_TASK_NOTIFICATIONS_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}