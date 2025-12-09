create index halodb.idx_gom_rmd_x_risk_delete_log_session_id on
    halodb.gom_rmd_x_risk_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"bc8c8a3087d1631c127e8e1bba28dbd529db5dfa","type":"INDEX","name":"IDX_GOM_RMD_X_RISK_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_RMD_X_RISK_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_RMD_X_RISK_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}