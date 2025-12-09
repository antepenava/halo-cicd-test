create index halodb.idx_halo_db_log_sessionid_2025_11_03 on
    halodb.halo_db_log_tbl_2025_11_03 (
        session_id
    );


-- sqlcl_snapshot {"hash":"354863c998af7ed7061b6158f6b213c3f13e952c","type":"INDEX","name":"IDX_HALO_DB_LOG_SESSIONID_2025_11_03","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_HALO_DB_LOG_SESSIONID_2025_11_03</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>HALO_DB_LOG_TBL_2025_11_03</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}