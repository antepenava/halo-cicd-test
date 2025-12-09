create index halodb.gom_wf_task_instance_idx6 on
    halodb.gom_wf_task_instance ( nvl(wf_flag_task_step, 0) );


-- sqlcl_snapshot {"hash":"6312e2c33ddc6f7a77db75d6f6254fb7adb9cc40","type":"INDEX","name":"GOM_WF_TASK_INSTANCE_IDX6","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_WF_TASK_INSTANCE_IDX6</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_WF_TASK_INSTANCE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>NVL(\"WF_FLAG_TASK_STEP\",0)</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}