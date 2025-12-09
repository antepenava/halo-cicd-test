create index halodb.idx_whodd_c_med_prod_cd_med_prod_id_e on
    halodb.whodd_c_med_prod_cd (
        med_prod_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"bd65e86409c31f9560c7587932342b7286ba9846","type":"INDEX","name":"IDX_WHODD_C_MED_PROD_CD_MED_PROD_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_MED_PROD_CD_MED_PROD_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_MED_PROD_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MED_PROD_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}