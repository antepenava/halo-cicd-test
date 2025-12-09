create index halodb.idx_halo_db_log_time_2025_11_23 on
    halodb.halo_db_log_tbl_2025_11_23 (
        log_timestamp
    );


-- sqlcl_snapshot {"hash":"0171fc5f2c3555ca6eb193854ae244721ee8f542","type":"INDEX","name":"IDX_HALO_DB_LOG_TIME_2025_11_23","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_HALO_DB_LOG_TIME_2025_11_23</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>HALO_DB_LOG_TBL_2025_11_23</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LOG_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}