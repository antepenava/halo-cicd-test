create index halodb.idx_gom_e2br3_g_k_device_delete_log_pk on
    halodb.gom_e2br3_g_k_device_delete_log (
        gom_e2br3_g_k_device_id
    );


-- sqlcl_snapshot {"hash":"19076e5188f70d859f533eed82cb073cf378c2ed","type":"INDEX","name":"IDX_GOM_E2BR3_G_K_DEVICE_DELETE_LOG_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_G_K_DEVICE_DELETE_LOG_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_G_K_DEVICE_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GOM_E2BR3_G_K_DEVICE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}