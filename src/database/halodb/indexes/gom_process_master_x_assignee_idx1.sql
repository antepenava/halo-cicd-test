create index halodb.gom_process_master_x_assignee_idx1 on
    halodb.gom_process_master_x_assignee (
        gxa_master_id,
        gxa_revision
    );


-- sqlcl_snapshot {"hash":"471e51f4c61fcfe37b9f8c5c3fc0276b4b96f123","type":"INDEX","name":"GOM_PROCESS_MASTER_X_ASSIGNEE_IDX1","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_PROCESS_MASTER_X_ASSIGNEE_IDX1</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER_X_ASSIGNEE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GXA_MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>GXA_REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}