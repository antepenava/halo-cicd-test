create index halodb.idx_halo_db_log_level_2025_11_09 on
    halodb.halo_db_log_tbl_2025_11_09 (
        log_level
    );


-- sqlcl_snapshot {"hash":"ad38a539709bbdd1cc0a1d25707c15030ccad403","type":"INDEX","name":"IDX_HALO_DB_LOG_LEVEL_2025_11_09","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_HALO_DB_LOG_LEVEL_2025_11_09</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>HALO_DB_LOG_TBL_2025_11_09</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LOG_LEVEL</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}