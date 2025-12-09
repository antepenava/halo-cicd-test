create index halodb.idx_gom_temp_lob_storage_entity_id on
    halodb.gom_temp_lob_storage (
        entity_id
    );


-- sqlcl_snapshot {"hash":"3fcff240b0aa3063b542eae5f415add5e4fe4a4d","type":"INDEX","name":"IDX_GOM_TEMP_LOB_STORAGE_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_TEMP_LOB_STORAGE_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_TEMP_LOB_STORAGE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}