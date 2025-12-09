create index halodb.idx_halo_db_log_package_2025_11_01 on
    halodb.halo_db_log_tbl_2025_11_01 (
        package_name
    );


-- sqlcl_snapshot {"hash":"5b8dbdd1e024b219cfee8e99b1597bb7f9e08245","type":"INDEX","name":"IDX_HALO_DB_LOG_PACKAGE_2025_11_01","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_HALO_DB_LOG_PACKAGE_2025_11_01</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>HALO_DB_LOG_TBL_2025_11_01</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PACKAGE_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}