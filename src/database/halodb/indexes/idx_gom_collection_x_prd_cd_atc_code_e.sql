create index halodb.idx_gom_collection_x_prd_cd_atc_code_e on
    halodb.gom_collection_x_prd (
        atc_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"146bbf70df2845af921d53e5d733b86fbfd58d5a","type":"INDEX","name":"IDX_GOM_COLLECTION_X_PRD_CD_ATC_CODE_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_COLLECTION_X_PRD_CD_ATC_CODE_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_COLLECTION_X_PRD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ATC_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}