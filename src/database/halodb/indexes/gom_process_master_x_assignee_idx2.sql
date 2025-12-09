create index halodb.gom_process_master_x_assignee_idx2 on
    halodb.gom_process_master_x_assignee (
        gxa_master_id,
        gxa_revision,
        assignment_type_id
    );


-- sqlcl_snapshot {"hash":"5b4ec818b80b13a30a7981b13a594f78a41eb5a6","type":"INDEX","name":"GOM_PROCESS_MASTER_X_ASSIGNEE_IDX2","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_PROCESS_MASTER_X_ASSIGNEE_IDX2</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER_X_ASSIGNEE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GXA_MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>GXA_REVISION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ASSIGNMENT_TYPE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}