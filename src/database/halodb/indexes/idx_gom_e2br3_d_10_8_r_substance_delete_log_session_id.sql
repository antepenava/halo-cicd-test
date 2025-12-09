create index halodb.idx_gom_e2br3_d_10_8_r_substance_delete_log_session_id on
    halodb.gom_e2br3_d_10_8_r_substance_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"7bad6403618fbab8a77d0efff4db0d1d1ee27a5a","type":"INDEX","name":"IDX_GOM_E2BR3_D_10_8_R_SUBSTANCE_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_D_10_8_R_SUBSTANCE_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_D_10_8_R_SUBSTANCE_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}