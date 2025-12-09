create index halodb.idx_mir_similar_incidents_period_delete_log_deleted_rowid on
    halodb.mir_similar_incidents_period_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"4a74c89e640ae03738f56a549090388ff0b226d5","type":"INDEX","name":"IDX_MIR_SIMILAR_INCIDENTS_PERIOD_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_SIMILAR_INCIDENTS_PERIOD_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_SIMILAR_INCIDENTS_PERIOD_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}