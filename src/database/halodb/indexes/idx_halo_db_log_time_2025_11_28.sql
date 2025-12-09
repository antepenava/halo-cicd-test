create index halodb.idx_halo_db_log_time_2025_11_28 on
    halodb.halo_db_log_tbl_2025_11_28 (
        log_timestamp
    );


-- sqlcl_snapshot {"hash":"17ce767439e0a5fa31500a7a9bf0b7068f427eed","type":"INDEX","name":"IDX_HALO_DB_LOG_TIME_2025_11_28","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_HALO_DB_LOG_TIME_2025_11_28</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>HALO_DB_LOG_TBL_2025_11_28</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LOG_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}