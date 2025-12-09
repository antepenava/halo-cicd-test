create index halodb.idx_gom_rmd_x_territory_delete_log_deleted_timestamp on
    halodb.gom_rmd_x_territory_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"74a27d3a3e6a5e74af8a4e0e8bcaad8caab2a057","type":"INDEX","name":"IDX_GOM_RMD_X_TERRITORY_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_RMD_X_TERRITORY_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_RMD_X_TERRITORY_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}