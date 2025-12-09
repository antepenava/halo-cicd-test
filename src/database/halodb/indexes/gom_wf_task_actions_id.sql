create index halodb.gom_wf_task_actions_id on
    halodb.gom_wf_task_actions (
        id
    );


-- sqlcl_snapshot {"hash":"afbe9dfd6f6a2a0fda94cdb1ca61ebdffe5dc0d1","type":"INDEX","name":"GOM_WF_TASK_ACTIONS_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_WF_TASK_ACTIONS_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_WF_TASK_ACTIONS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}