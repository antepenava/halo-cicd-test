create index halodb.idx_gom_device_import_log_entity_id on
    halodb.gom_device_import_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"f0aca4d9b9009760c9da543f86b3f4ccf9f1799a","type":"INDEX","name":"IDX_GOM_DEVICE_IMPORT_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_DEVICE_IMPORT_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_DEVICE_IMPORT_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}