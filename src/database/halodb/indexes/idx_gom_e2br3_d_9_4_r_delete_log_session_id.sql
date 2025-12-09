create index halodb.idx_gom_e2br3_d_9_4_r_delete_log_session_id on
    halodb.gom_e2br3_d_9_4_r_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"29d217d545e8ea61a2ad79820a5c032449237185","type":"INDEX","name":"IDX_GOM_E2BR3_D_9_4_R_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_D_9_4_R_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_D_9_4_R_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}