create index halodb.idx_halo_db_log_module_2025_10_30 on
    halodb.halo_db_log_tbl_2025_10_30 (
        module_name
    );


-- sqlcl_snapshot {"hash":"52e118cca97108206b20560766aff4af5fc26e53","type":"INDEX","name":"IDX_HALO_DB_LOG_MODULE_2025_10_30","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_HALO_DB_LOG_MODULE_2025_10_30</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>HALO_DB_LOG_TBL_2025_10_30</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MODULE_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}