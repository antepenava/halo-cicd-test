create index halodb.idx_term_level_x_collection_delete_log_deleted_timestamp on
    halodb.term_level_x_collection_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"c8843b5022f1ac37bff594455a979b9dc47dda96","type":"INDEX","name":"IDX_TERM_LEVEL_X_COLLECTION_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_TERM_LEVEL_X_COLLECTION_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>TERM_LEVEL_X_COLLECTION_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}