create index halodb.idx_gom_e2br3_d_8_r_delete_log_deleted_timestamp on
    halodb.gom_e2br3_d_8_r_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"b239fbbdcddbfbe187c52c3fd73d1f652cc7c9f9","type":"INDEX","name":"IDX_GOM_E2BR3_D_8_R_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_D_8_R_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_D_8_R_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}