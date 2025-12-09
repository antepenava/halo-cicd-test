create index halodb.idx_gom_e2br3_d_10_8_r_substance_delete_log_deleted_timestamp on
    halodb.gom_e2br3_d_10_8_r_substance_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"109bdef746a9a0f6eb4e4668fa83341fdc6ad263","type":"INDEX","name":"IDX_GOM_E2BR3_D_10_8_R_SUBSTANCE_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_D_10_8_R_SUBSTANCE_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_D_10_8_R_SUBSTANCE_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}