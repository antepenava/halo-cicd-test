create index halodb.idx_gom_activity_reg_delete_log_session_id on
    halodb.gom_activity_reg_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"f10e6c65127494eb9e6c85909a3b7e95901975f4","type":"INDEX","name":"IDX_GOM_ACTIVITY_REG_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_ACTIVITY_REG_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ACTIVITY_REG_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}