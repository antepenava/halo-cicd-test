create index halodb.idx_halo_db_log_sessionid_2025_11_10 on
    halodb.halo_db_log_tbl_2025_11_10 (
        session_id
    );


-- sqlcl_snapshot {"hash":"1712c63dbd35552c451d3f8f51428414df2dbb44","type":"INDEX","name":"IDX_HALO_DB_LOG_SESSIONID_2025_11_10","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_HALO_DB_LOG_SESSIONID_2025_11_10</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>HALO_DB_LOG_TBL_2025_11_10</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}