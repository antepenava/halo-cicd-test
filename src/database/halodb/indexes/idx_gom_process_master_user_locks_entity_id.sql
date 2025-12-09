create index halodb.idx_gom_process_master_user_locks_entity_id on
    halodb.gom_process_master_user_locks (
        entity_id
    );


-- sqlcl_snapshot {"hash":"2411e0797d958da8257eeae11b0b48a0dd39c7a9","type":"INDEX","name":"IDX_GOM_PROCESS_MASTER_USER_LOCKS_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_PROCESS_MASTER_USER_LOCKS_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER_USER_LOCKS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}