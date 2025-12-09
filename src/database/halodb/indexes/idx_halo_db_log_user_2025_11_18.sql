create index halodb.idx_halo_db_log_user_2025_11_18 on
    halodb.halo_db_log_tbl_2025_11_18 (
        user_name
    );


-- sqlcl_snapshot {"hash":"a8ae4e39894289117e46806c25a5d22c95854356","type":"INDEX","name":"IDX_HALO_DB_LOG_USER_2025_11_18","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_HALO_DB_LOG_USER_2025_11_18</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>HALO_DB_LOG_TBL_2025_11_18</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>USER_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}