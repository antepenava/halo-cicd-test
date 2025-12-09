create index halodb.gom_wf_task_instance_idx5 on
    halodb.gom_wf_task_instance ( nvl(wf_task_instance_completed, 0) );


-- sqlcl_snapshot {"hash":"35955447594b76bea5865ccf6f1cbd153f7f4c9f","type":"INDEX","name":"GOM_WF_TASK_INSTANCE_IDX5","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_WF_TASK_INSTANCE_IDX5</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_WF_TASK_INSTANCE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>NVL(\"WF_TASK_INSTANCE_COMPLETED\",0)</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}