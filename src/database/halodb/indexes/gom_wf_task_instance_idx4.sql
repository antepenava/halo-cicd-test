create index halodb.gom_wf_task_instance_idx4 on
    halodb.gom_wf_task_instance (
        wf_task_instance_createtime
    );


-- sqlcl_snapshot {"hash":"2bd9d8b4ed8d1daa9d491827971d861410d2e084","type":"INDEX","name":"GOM_WF_TASK_INSTANCE_IDX4","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_WF_TASK_INSTANCE_IDX4</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_WF_TASK_INSTANCE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WF_TASK_INSTANCE_CREATETIME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}