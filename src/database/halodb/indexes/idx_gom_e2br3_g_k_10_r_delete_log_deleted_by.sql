create index halodb.idx_gom_e2br3_g_k_10_r_delete_log_deleted_by on
    halodb.gom_e2br3_g_k_10_r_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"34b1a89533ff8e12a77358acdc2d30edf707e04e","type":"INDEX","name":"IDX_GOM_E2BR3_G_K_10_R_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_G_K_10_R_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_G_K_10_R_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}