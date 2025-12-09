create index halodb.idx_gom_activity_reg_delete_log_deleted_rowid on
    halodb.gom_activity_reg_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"7a765538eb4497ea48387d5e22ce2597b5426cdd","type":"INDEX","name":"IDX_GOM_ACTIVITY_REG_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_ACTIVITY_REG_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ACTIVITY_REG_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}