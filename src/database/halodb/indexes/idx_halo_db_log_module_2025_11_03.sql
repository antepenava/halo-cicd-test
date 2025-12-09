create index halodb.idx_halo_db_log_module_2025_11_03 on
    halodb.halo_db_log_tbl_2025_11_03 (
        module_name
    );


-- sqlcl_snapshot {"hash":"7397b66a22b16a20e099a3c350698ce7b44edffe","type":"INDEX","name":"IDX_HALO_DB_LOG_MODULE_2025_11_03","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_HALO_DB_LOG_MODULE_2025_11_03</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>HALO_DB_LOG_TBL_2025_11_03</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MODULE_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}