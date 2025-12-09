create index halodb.idx_sae_batch_delete_log_deleted_by on
    halodb.sae_batch_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"e86f36b3fa8ecb524ed38fa5ccf9cf179c5e412d","type":"INDEX","name":"IDX_SAE_BATCH_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_SAE_BATCH_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>SAE_BATCH_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}