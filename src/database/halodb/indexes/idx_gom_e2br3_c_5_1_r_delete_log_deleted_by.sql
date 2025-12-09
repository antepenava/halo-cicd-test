create index halodb.idx_gom_e2br3_c_5_1_r_delete_log_deleted_by on
    halodb.gom_e2br3_c_5_1_r_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"22442486f0fce12c4390a381e1e1da3c1981be1e","type":"INDEX","name":"IDX_GOM_E2BR3_C_5_1_R_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_C_5_1_R_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_C_5_1_R_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}