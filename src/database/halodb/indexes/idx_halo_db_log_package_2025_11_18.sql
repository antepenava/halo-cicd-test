create index halodb.idx_halo_db_log_package_2025_11_18 on
    halodb.halo_db_log_tbl_2025_11_18 (
        package_name
    );


-- sqlcl_snapshot {"hash":"db27af683203bb538c24b77d70ec6abee30ba886","type":"INDEX","name":"IDX_HALO_DB_LOG_PACKAGE_2025_11_18","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_HALO_DB_LOG_PACKAGE_2025_11_18</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>HALO_DB_LOG_TBL_2025_11_18</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PACKAGE_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}