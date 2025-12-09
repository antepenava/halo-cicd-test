create index halodb.idx_halo_db_log_user_2025_11_24 on
    halodb.halo_db_log_tbl_2025_11_24 (
        user_name
    );


-- sqlcl_snapshot {"hash":"eddaab48511caa7a81948932363396d3e7ba007c","type":"INDEX","name":"IDX_HALO_DB_LOG_USER_2025_11_24","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_HALO_DB_LOG_USER_2025_11_24</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>HALO_DB_LOG_TBL_2025_11_24</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>USER_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}