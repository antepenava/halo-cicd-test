create index halodb.idx_mir_initial_reporter_info_delete_log_deleted_timestamp on
    halodb.mir_initial_reporter_info_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"7aa7cf343905c165699d52746238aeaec1a9b5ec","type":"INDEX","name":"IDX_MIR_INITIAL_REPORTER_INFO_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_INITIAL_REPORTER_INFO_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_INITIAL_REPORTER_INFO_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}