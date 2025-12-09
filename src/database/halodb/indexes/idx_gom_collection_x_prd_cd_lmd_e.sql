create index halodb.idx_gom_collection_x_prd_cd_lmd_e on
    halodb.gom_collection_x_prd (
        last_modified_date,
        entity_id
    );


-- sqlcl_snapshot {"hash":"4ddf4a32f40eefdfa34dcadca6fcdbda5572f94e","type":"INDEX","name":"IDX_GOM_COLLECTION_X_PRD_CD_LMD_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_COLLECTION_X_PRD_CD_LMD_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_COLLECTION_X_PRD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}