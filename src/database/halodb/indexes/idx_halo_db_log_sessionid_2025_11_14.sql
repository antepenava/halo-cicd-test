create index halodb.idx_halo_db_log_sessionid_2025_11_14 on
    halodb.halo_db_log_tbl_2025_11_14 (
        session_id
    );


-- sqlcl_snapshot {"hash":"32a25e866e3c3941d39dc65241808c2f9c6babba","type":"INDEX","name":"IDX_HALO_DB_LOG_SESSIONID_2025_11_14","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_HALO_DB_LOG_SESSIONID_2025_11_14</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>HALO_DB_LOG_TBL_2025_11_14</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}