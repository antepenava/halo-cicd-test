create index halodb.idx_gom_process_master_linked_records_delete_log_session_id on
    halodb.gom_process_master_linked_records_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"8092e866f00e2ac45ed07fa8daf764ba2f8f5ac6","type":"INDEX","name":"IDX_GOM_PROCESS_MASTER_LINKED_RECORDS_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_PROCESS_MASTER_LINKED_RECORDS_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER_LINKED_RECORDS_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}