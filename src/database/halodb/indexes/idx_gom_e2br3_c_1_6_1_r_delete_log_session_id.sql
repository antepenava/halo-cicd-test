create index halodb.idx_gom_e2br3_c_1_6_1_r_delete_log_session_id on
    halodb.gom_e2br3_c_1_6_1_r_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"3475cb10adfaaba49963eb67e16359307ed87ce1","type":"INDEX","name":"IDX_GOM_E2BR3_C_1_6_1_R_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_C_1_6_1_R_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_C_1_6_1_R_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}