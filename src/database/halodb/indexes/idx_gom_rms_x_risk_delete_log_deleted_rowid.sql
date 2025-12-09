create index halodb.idx_gom_rms_x_risk_delete_log_deleted_rowid on
    halodb.gom_rms_x_risk_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"31d17baff992c42418d7d2727b69aba2b725bacb","type":"INDEX","name":"IDX_GOM_RMS_X_RISK_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_RMS_X_RISK_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_RMS_X_RISK_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}