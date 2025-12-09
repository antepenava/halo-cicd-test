create index halodb.idx_whodd_c_ingredient_cd_ingredient_id_e on
    halodb.whodd_c_ingredient_cd (
        ingredient_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"dc4e68cba3ed5b85029896495f209de26d8b2257","type":"INDEX","name":"IDX_WHODD_C_INGREDIENT_CD_INGREDIENT_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_INGREDIENT_CD_INGREDIENT_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_INGREDIENT_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>INGREDIENT_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}