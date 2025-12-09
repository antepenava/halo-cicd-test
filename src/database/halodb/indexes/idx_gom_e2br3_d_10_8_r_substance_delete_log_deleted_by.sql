create index halodb.idx_gom_e2br3_d_10_8_r_substance_delete_log_deleted_by on
    halodb.gom_e2br3_d_10_8_r_substance_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"eee99db2aa04e8c412c3eda295926732bfb1ef12","type":"INDEX","name":"IDX_GOM_E2BR3_D_10_8_R_SUBSTANCE_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_D_10_8_R_SUBSTANCE_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_D_10_8_R_SUBSTANCE_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}