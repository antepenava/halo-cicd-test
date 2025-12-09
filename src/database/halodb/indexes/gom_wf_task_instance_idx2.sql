create index halodb.gom_wf_task_instance_idx2 on
    halodb.gom_wf_task_instance (
        wf_task_instance_taskid
    );


-- sqlcl_snapshot {"hash":"befa051be9bca1dcefb05292d02c379ab14835f4","type":"INDEX","name":"GOM_WF_TASK_INSTANCE_IDX2","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_WF_TASK_INSTANCE_IDX2</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_WF_TASK_INSTANCE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WF_TASK_INSTANCE_TASKID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}