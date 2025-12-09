create index halodb.idx_gom_capa_x_task_delete_log_deleted_rowid on
    halodb.gom_capa_x_task_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"1fbec8eeeeb597606908cd98285a63b772b47c55","type":"INDEX","name":"IDX_GOM_CAPA_X_TASK_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_CAPA_X_TASK_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_CAPA_X_TASK_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}