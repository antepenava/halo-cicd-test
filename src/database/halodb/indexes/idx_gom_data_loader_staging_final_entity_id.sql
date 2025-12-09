create index halodb.idx_gom_data_loader_staging_final_entity_id on
    halodb.gom_data_loader_staging_final (
        entity_id
    );


-- sqlcl_snapshot {"hash":"1f64d79ede57d19112a455a3d9559163cd892422","type":"INDEX","name":"IDX_GOM_DATA_LOADER_STAGING_FINAL_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_DATA_LOADER_STAGING_FINAL_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_DATA_LOADER_STAGING_FINAL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}