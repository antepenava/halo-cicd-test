create index halodb.idx_halo_db_log_package_2025_11_11 on
    halodb.halo_db_log_tbl_2025_11_11 (
        package_name
    );


-- sqlcl_snapshot {"hash":"622ad6c56c9893fb44213d96e31f7b570853a8e4","type":"INDEX","name":"IDX_HALO_DB_LOG_PACKAGE_2025_11_11","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_HALO_DB_LOG_PACKAGE_2025_11_11</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>HALO_DB_LOG_TBL_2025_11_11</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PACKAGE_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}