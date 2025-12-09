create index halodb.gom_wf_task_notifications_id on
    halodb.gom_wf_task_notifications (
        id
    );


-- sqlcl_snapshot {"hash":"6fa22b8ed1575ee291a5b0f7b9c45ad2faeb2e78","type":"INDEX","name":"GOM_WF_TASK_NOTIFICATIONS_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_WF_TASK_NOTIFICATIONS_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_WF_TASK_NOTIFICATIONS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}