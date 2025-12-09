create index halodb.idx_gom_device_comm_import_log_entity_id on
    halodb.gom_device_comm_import_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"5ad1b562354b7aa7a2067633c449f9b518ecea0a","type":"INDEX","name":"IDX_GOM_DEVICE_COMM_IMPORT_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_DEVICE_COMM_IMPORT_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_DEVICE_COMM_IMPORT_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}