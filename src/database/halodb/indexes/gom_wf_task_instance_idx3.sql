create index halodb.gom_wf_task_instance_idx3 on
    halodb.gom_wf_task_instance (
        wf_id
    );


-- sqlcl_snapshot {"hash":"8fdc5ceda11233445a56ce15217f466a4408aacd","type":"INDEX","name":"GOM_WF_TASK_INSTANCE_IDX3","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_WF_TASK_INSTANCE_IDX3</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_WF_TASK_INSTANCE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WF_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}