create index halodb.idx_gom_process_master_user_locks_released_entity_id on
    halodb.gom_process_master_user_locks_released (
        entity_id
    );


-- sqlcl_snapshot {"hash":"c96c096ed377cbf23441beb9d47ec6a0b17e1fd5","type":"INDEX","name":"IDX_GOM_PROCESS_MASTER_USER_LOCKS_RELEASED_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_PROCESS_MASTER_USER_LOCKS_RELEASED_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER_USER_LOCKS_RELEASED</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}