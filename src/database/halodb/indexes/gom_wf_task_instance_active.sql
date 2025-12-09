create unique index halodb.gom_wf_task_instance_active on
    halodb.gom_wf_task_instance (
            case
            wf_task_instance_completed
            when 0 then
                    wf_task_processrecordid
            else
                null
            end
    );


-- sqlcl_snapshot {"hash":"82ba2c5cd19be09c8b91f7ddf2ae8fe88b6d7631","type":"INDEX","name":"GOM_WF_TASK_INSTANCE_ACTIVE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_WF_TASK_INSTANCE_ACTIVE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_WF_TASK_INSTANCE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>CASE \"WF_TASK_INSTANCE_COMPLETED\" WHEN 0 THEN \"WF_TASK_PROCESSRECORDID\" ELSE NULL END </NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}