create unique index halodb.gom_data_load_templates_con on
    halodb.gom_data_load_templates (
        gom_dl_map_name,
        gom_dl_map_source_field,
        gom_dl_map_target_item_name,
        entity_id
    );


-- sqlcl_snapshot {"hash":"5961e41595cf24cbfebff1a4873e949542ba877b","type":"INDEX","name":"GOM_DATA_LOAD_TEMPLATES_CON","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_DATA_LOAD_TEMPLATES_CON</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_DATA_LOAD_TEMPLATES</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GOM_DL_MAP_NAME</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>GOM_DL_MAP_SOURCE_FIELD</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>GOM_DL_MAP_TARGET_ITEM_NAME</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}