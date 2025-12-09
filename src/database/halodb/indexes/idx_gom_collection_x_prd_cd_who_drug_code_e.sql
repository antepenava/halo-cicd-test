create index halodb.idx_gom_collection_x_prd_cd_who_drug_code_e on
    halodb.gom_collection_x_prd (
        who_drug_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"db58f24f73451f93b6516cb7fdbfd2d68eb78f4e","type":"INDEX","name":"IDX_GOM_COLLECTION_X_PRD_CD_WHO_DRUG_CODE_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_COLLECTION_X_PRD_CD_WHO_DRUG_CODE_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_COLLECTION_X_PRD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHO_DRUG_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}