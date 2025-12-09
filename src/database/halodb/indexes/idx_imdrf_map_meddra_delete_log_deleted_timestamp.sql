create index halodb.idx_imdrf_map_meddra_delete_log_deleted_timestamp on
    halodb.imdrf_map_meddra_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"2a7c2b4d3a8cbd3147d69cde8a312d06bfdefdc6","type":"INDEX","name":"IDX_IMDRF_MAP_MEDDRA_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IMDRF_MAP_MEDDRA_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IMDRF_MAP_MEDDRA_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}