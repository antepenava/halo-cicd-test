create index halodb.idx_mir_initial_reporter_info_delete_log_deleted_rowid on
    halodb.mir_initial_reporter_info_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"be6e76376e0a6cec6a5ba055c0cfc5cb3a709e3d","type":"INDEX","name":"IDX_MIR_INITIAL_REPORTER_INFO_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_INITIAL_REPORTER_INFO_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_INITIAL_REPORTER_INFO_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}