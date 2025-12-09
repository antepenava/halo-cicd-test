create index halodb.gom_wf_task_instance_idx1 on
    halodb.gom_wf_task_instance (
        wf_task_processrecordid,
        process_record_revision
    );


-- sqlcl_snapshot {"hash":"95a9af09163108a6ad83034ed0e1564ee4e36dc1","type":"INDEX","name":"GOM_WF_TASK_INSTANCE_IDX1","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_WF_TASK_INSTANCE_IDX1</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_WF_TASK_INSTANCE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WF_TASK_PROCESSRECORDID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>PROCESS_RECORD_REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}