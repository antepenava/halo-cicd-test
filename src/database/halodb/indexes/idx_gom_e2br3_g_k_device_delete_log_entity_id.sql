create index halodb.idx_gom_e2br3_g_k_device_delete_log_entity_id on
    halodb.gom_e2br3_g_k_device_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"96a79e0e2c7f0f0473d395c75b6fae8c501abb35","type":"INDEX","name":"IDX_GOM_E2BR3_G_K_DEVICE_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_G_K_DEVICE_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_G_K_DEVICE_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}