create index halodb.idx_gom_wf_task_actions_delete_log_deleted_by on
    halodb.gom_wf_task_actions_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"3bbdb9f859cb1eea81a3eb0dac854d0c4a76fe1d","type":"INDEX","name":"IDX_GOM_WF_TASK_ACTIONS_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_WF_TASK_ACTIONS_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_WF_TASK_ACTIONS_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}