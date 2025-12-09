create index halodb.idx_mir_similar_incidents_period_delete_log_deleted_by on
    halodb.mir_similar_incidents_period_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"82e1af9e53a8323c72ddcfb6c04c0cf434a3c78e","type":"INDEX","name":"IDX_MIR_SIMILAR_INCIDENTS_PERIOD_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_SIMILAR_INCIDENTS_PERIOD_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_SIMILAR_INCIDENTS_PERIOD_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}