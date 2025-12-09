create index halodb.idx_mir_psr_participating_country_delete_log_deleted_timestamp on
    halodb.mir_psr_participating_country_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"d9669c50052c659a88eae323dbf676f012253fc6","type":"INDEX","name":"IDX_MIR_PSR_PARTICIPATING_COUNTRY_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_PSR_PARTICIPATING_COUNTRY_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_PSR_PARTICIPATING_COUNTRY_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}