create index halodb.idx_gom_wf_task_notifications_entity_id on
    halodb.gom_wf_task_notifications (
        entity_id
    );


-- sqlcl_snapshot {"hash":"0a734b769ec93db11881bf3d73129dc7da8fa614","type":"INDEX","name":"IDX_GOM_WF_TASK_NOTIFICATIONS_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_WF_TASK_NOTIFICATIONS_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_WF_TASK_NOTIFICATIONS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}