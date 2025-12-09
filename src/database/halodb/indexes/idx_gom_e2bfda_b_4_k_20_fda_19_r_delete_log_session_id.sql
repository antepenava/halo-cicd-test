create index halodb.idx_gom_e2bfda_b_4_k_20_fda_19_r_delete_log_session_id on
    halodb.gom_e2bfda_b_4_k_20_fda_19_r_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"69039a61b5a5059c32d59109dbb22bebfdb6bcaa","type":"INDEX","name":"IDX_GOM_E2BFDA_B_4_K_20_FDA_19_R_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BFDA_B_4_K_20_FDA_19_R_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BFDA_B_4_K_20_FDA_19_R_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}