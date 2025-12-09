create index halodb.idx_gom_data_load_templates_delete_log_entity_id on
    halodb.gom_data_load_templates_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"d8fc1409d278e313791e32a0c35f8ba1f6ae743d","type":"INDEX","name":"IDX_GOM_DATA_LOAD_TEMPLATES_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_DATA_LOAD_TEMPLATES_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_DATA_LOAD_TEMPLATES_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}