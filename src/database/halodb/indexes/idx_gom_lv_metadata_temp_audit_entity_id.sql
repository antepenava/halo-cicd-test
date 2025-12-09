create index halodb.idx_gom_lv_metadata_temp_audit_entity_id on
    halodb.gom_lv_metadata_temp_audit (
        entity_id
    );


-- sqlcl_snapshot {"hash":"49ee1f9cefb4566c06c79e1642fc7473a7a016b7","type":"INDEX","name":"IDX_GOM_LV_METADATA_TEMP_AUDIT_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_LV_METADATA_TEMP_AUDIT_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_LV_METADATA_TEMP_AUDIT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}