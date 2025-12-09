create index halodb.idx_mir_admin_info_delete_log_entity_id on
    halodb.mir_admin_info_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"8a9e1b6a5fc2e393bde8ed45fee75a9cc11b8e1c","type":"INDEX","name":"IDX_MIR_ADMIN_INFO_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_ADMIN_INFO_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_ADMIN_INFO_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}