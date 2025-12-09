create index halodb.idx_gom_e2br3_h_3_r_delete_log_deleted_rowid on
    halodb.gom_e2br3_h_3_r_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"c589d9cd549946d5ddaf2ea8a5ed82399018bbe7","type":"INDEX","name":"IDX_GOM_E2BR3_H_3_R_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_H_3_R_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_H_3_R_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}