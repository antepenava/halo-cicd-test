create index halodb.idx_gom_rmd_x_territory_delete_log_deleted_rowid on
    halodb.gom_rmd_x_territory_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"aa3f83a17c70a71f5b4990b4d6e839d5f0becbab","type":"INDEX","name":"IDX_GOM_RMD_X_TERRITORY_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_RMD_X_TERRITORY_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_RMD_X_TERRITORY_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}