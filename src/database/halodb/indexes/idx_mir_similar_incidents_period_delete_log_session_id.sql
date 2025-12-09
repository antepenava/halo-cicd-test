create index halodb.idx_mir_similar_incidents_period_delete_log_session_id on
    halodb.mir_similar_incidents_period_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"f3cd8e41218ca26aa57a261ff15f40e3c2497c20","type":"INDEX","name":"IDX_MIR_SIMILAR_INCIDENTS_PERIOD_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_SIMILAR_INCIDENTS_PERIOD_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_SIMILAR_INCIDENTS_PERIOD_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}