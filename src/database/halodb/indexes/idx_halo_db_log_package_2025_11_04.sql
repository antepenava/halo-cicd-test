create index halodb.idx_halo_db_log_package_2025_11_04 on
    halodb.halo_db_log_tbl_2025_11_04 (
        package_name
    );


-- sqlcl_snapshot {"hash":"1ee729ddf40cfd6ec298bcfcc362ac6086e36465","type":"INDEX","name":"IDX_HALO_DB_LOG_PACKAGE_2025_11_04","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_HALO_DB_LOG_PACKAGE_2025_11_04</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>HALO_DB_LOG_TBL_2025_11_04</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PACKAGE_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}