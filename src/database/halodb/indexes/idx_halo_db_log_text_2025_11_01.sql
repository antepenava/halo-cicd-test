create index halodb.idx_halo_db_log_text_2025_11_01 on
    halodb.halo_db_log_tbl_2025_11_01 (
        log_text
    );


-- sqlcl_snapshot {"hash":"3c4272223c7e492e48008fe68f9b177a5ff9839b","type":"INDEX","name":"IDX_HALO_DB_LOG_TEXT_2025_11_01","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_HALO_DB_LOG_TEXT_2025_11_01</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>HALO_DB_LOG_TBL_2025_11_01</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LOG_TEXT</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}