create index halodb.idx_mir_initial_reporter_info_delete_log_entity_id on
    halodb.mir_initial_reporter_info_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"affd156f200475f0ea6cf7c6f2e9d4bb8b39dc40","type":"INDEX","name":"IDX_MIR_INITIAL_REPORTER_INFO_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_INITIAL_REPORTER_INFO_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_INITIAL_REPORTER_INFO_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}