create index halodb.idx_gom_e2br3_e_x_references_delete_log_session_id on
    halodb.gom_e2br3_e_x_references_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"b4cf08ee4e14b47ddf4031a1fe812271d5e91aa2","type":"INDEX","name":"IDX_GOM_E2BR3_E_X_REFERENCES_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_E_X_REFERENCES_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_E_X_REFERENCES_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}