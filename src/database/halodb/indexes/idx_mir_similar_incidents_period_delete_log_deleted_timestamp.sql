create index halodb.idx_mir_similar_incidents_period_delete_log_deleted_timestamp on
    halodb.mir_similar_incidents_period_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"159a252cd7e6a7a44a57fd6f5ed34d0cab72092c","type":"INDEX","name":"IDX_MIR_SIMILAR_INCIDENTS_PERIOD_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_SIMILAR_INCIDENTS_PERIOD_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_SIMILAR_INCIDENTS_PERIOD_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}