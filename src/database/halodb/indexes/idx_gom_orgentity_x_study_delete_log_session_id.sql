create index halodb.idx_gom_orgentity_x_study_delete_log_session_id on
    halodb.gom_orgentity_x_study_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"890e1a303560c7f93d04cc17acfe4db8be3be42b","type":"INDEX","name":"IDX_GOM_ORGENTITY_X_STUDY_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_ORGENTITY_X_STUDY_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ORGENTITY_X_STUDY_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}