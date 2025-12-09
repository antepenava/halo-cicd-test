create index halodb.idx_halo_db_log_sessionid_2025_11_21 on
    halodb.halo_db_log_tbl_2025_11_21 (
        session_id
    );


-- sqlcl_snapshot {"hash":"dccb8d24371844815c7c2f8f14490ec8d3d2e9ea","type":"INDEX","name":"IDX_HALO_DB_LOG_SESSIONID_2025_11_21","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_HALO_DB_LOG_SESSIONID_2025_11_21</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>HALO_DB_LOG_TBL_2025_11_21</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}