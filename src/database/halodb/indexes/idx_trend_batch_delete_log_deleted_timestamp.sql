create index halodb.idx_trend_batch_delete_log_deleted_timestamp on
    halodb.trend_batch_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"9c52029ead572bb292281a203b9a908b7ef755ff","type":"INDEX","name":"IDX_TREND_BATCH_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_TREND_BATCH_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>TREND_BATCH_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}