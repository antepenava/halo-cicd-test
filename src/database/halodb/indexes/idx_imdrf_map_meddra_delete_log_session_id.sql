create index halodb.idx_imdrf_map_meddra_delete_log_session_id on
    halodb.imdrf_map_meddra_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"e01787971c7093d6455ff6686cd5c8a3c6b662d5","type":"INDEX","name":"IDX_IMDRF_MAP_MEDDRA_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IMDRF_MAP_MEDDRA_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IMDRF_MAP_MEDDRA_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}