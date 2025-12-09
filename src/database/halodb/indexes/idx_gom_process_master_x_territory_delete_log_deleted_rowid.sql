create index halodb.idx_gom_process_master_x_territory_delete_log_deleted_rowid on
    halodb.gom_process_master_x_territory_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"e7da6ddbd8a8671d780b6281e5542b3274788141","type":"INDEX","name":"IDX_GOM_PROCESS_MASTER_X_TERRITORY_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_PROCESS_MASTER_X_TERRITORY_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER_X_TERRITORY_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}