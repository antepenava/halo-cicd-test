create index halodb.idx_gom_rmd_x_risk_delete_log_entity_id on
    halodb.gom_rmd_x_risk_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"e3ecb53785655f9071111ab7b3b528a3951ab6e4","type":"INDEX","name":"IDX_GOM_RMD_X_RISK_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_RMD_X_RISK_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_RMD_X_RISK_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}