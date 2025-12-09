create index halodb.idx_halo_db_log_time_2025_10_31 on
    halodb.halo_db_log_tbl_2025_10_31 (
        log_timestamp
    );


-- sqlcl_snapshot {"hash":"53ae27695e9ce76f4f5a63ffaf8f42386650abdb","type":"INDEX","name":"IDX_HALO_DB_LOG_TIME_2025_10_31","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_HALO_DB_LOG_TIME_2025_10_31</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>HALO_DB_LOG_TBL_2025_10_31</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LOG_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}