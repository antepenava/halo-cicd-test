create index halodb.idx_gom_risk_x_rmm_delete_log_deleted_timestamp on
    halodb.gom_risk_x_rmm_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"835924da75beb080ba03dc74be63340af39dc413","type":"INDEX","name":"IDX_GOM_RISK_X_RMM_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_RISK_X_RMM_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_RISK_X_RMM_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}