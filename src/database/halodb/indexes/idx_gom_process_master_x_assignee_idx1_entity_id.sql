create index halodb.idx_gom_process_master_x_assignee_idx1_entity_id on
    halodb.gom_process_master_x_assignee (
        entity_id
    );


-- sqlcl_snapshot {"hash":"c03d676c3217577c76c62f62cbe6930fe7256ead","type":"INDEX","name":"IDX_GOM_PROCESS_MASTER_X_ASSIGNEE_IDX1_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_PROCESS_MASTER_X_ASSIGNEE_IDX1_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER_X_ASSIGNEE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}