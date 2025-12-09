create index halodb.idx_gom_wf_task_actions_last_modified_date on
    halodb.gom_wf_task_actions (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"51409f4a3995ab7155347df695fb213d11efed56","type":"INDEX","name":"IDX_GOM_WF_TASK_ACTIONS_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_WF_TASK_ACTIONS_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_WF_TASK_ACTIONS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}