create index halodb.idx_gom_e2br3_h_3_r_delete_log_deleted_timestamp on
    halodb.gom_e2br3_h_3_r_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"90fa719a3082f2133190f51026d8cdfa72fcc39a","type":"INDEX","name":"IDX_GOM_E2BR3_H_3_R_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_H_3_R_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_H_3_R_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}