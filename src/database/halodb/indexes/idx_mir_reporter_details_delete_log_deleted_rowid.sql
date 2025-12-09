create index halodb.idx_mir_reporter_details_delete_log_deleted_rowid on
    halodb.mir_reporter_details_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"fa4e15ce1ccfe21e15bf85bf62ed07f36594edca","type":"INDEX","name":"IDX_MIR_REPORTER_DETAILS_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_REPORTER_DETAILS_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_REPORTER_DETAILS_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}