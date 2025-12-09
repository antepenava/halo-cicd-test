create index halodb.idx_halo_db_log_user_2025_11_22 on
    halodb.halo_db_log_tbl_2025_11_22 (
        user_name
    );


-- sqlcl_snapshot {"hash":"7293e432d9e38e25ffac0beb19624e9d4f245d8d","type":"INDEX","name":"IDX_HALO_DB_LOG_USER_2025_11_22","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_HALO_DB_LOG_USER_2025_11_22</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>HALO_DB_LOG_TBL_2025_11_22</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>USER_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}