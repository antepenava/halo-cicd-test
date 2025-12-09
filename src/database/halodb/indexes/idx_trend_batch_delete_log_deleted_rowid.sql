create index halodb.idx_trend_batch_delete_log_deleted_rowid on
    halodb.trend_batch_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"73d18dcf6b00ba3777da3c9e1d6f66d6bb3ba377","type":"INDEX","name":"IDX_TREND_BATCH_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_TREND_BATCH_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>TREND_BATCH_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}