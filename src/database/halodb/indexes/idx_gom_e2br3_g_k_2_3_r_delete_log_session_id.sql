create index halodb.idx_gom_e2br3_g_k_2_3_r_delete_log_session_id on
    halodb.gom_e2br3_g_k_2_3_r_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"20c5d8082b73b76dc82b431c76b857f4f64feb45","type":"INDEX","name":"IDX_GOM_E2BR3_G_K_2_3_R_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_G_K_2_3_R_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_G_K_2_3_R_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}