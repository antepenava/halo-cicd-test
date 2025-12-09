create index halodb.idx_psr_batch_delete_log_deleted_timestamp on
    halodb.psr_batch_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"e77fd004c94430dda9b8ecbd00ed30e34ba79dd0","type":"INDEX","name":"IDX_PSR_BATCH_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_PSR_BATCH_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>PSR_BATCH_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}