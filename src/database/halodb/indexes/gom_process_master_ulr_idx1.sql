create index halodb.gom_process_master_ulr_idx1 on
    halodb.gom_process_master_user_locks_released (
        master_id,
        revision
    );


-- sqlcl_snapshot {"hash":"ddc90f6b5f9101e340647634ab289112f42b725d","type":"INDEX","name":"GOM_PROCESS_MASTER_ULR_IDX1","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_PROCESS_MASTER_ULR_IDX1</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER_USER_LOCKS_RELEASED</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}