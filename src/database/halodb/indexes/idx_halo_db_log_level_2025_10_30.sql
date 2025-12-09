create index halodb.idx_halo_db_log_level_2025_10_30 on
    halodb.halo_db_log_tbl_2025_10_30 (
        log_level
    );


-- sqlcl_snapshot {"hash":"ebb49dac677a5abf1c7e267d2cad8afe1d7b97af","type":"INDEX","name":"IDX_HALO_DB_LOG_LEVEL_2025_10_30","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_HALO_DB_LOG_LEVEL_2025_10_30</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>HALO_DB_LOG_TBL_2025_10_30</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LOG_LEVEL</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}