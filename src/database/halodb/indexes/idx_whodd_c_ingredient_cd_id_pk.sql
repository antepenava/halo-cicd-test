create unique index halodb.idx_whodd_c_ingredient_cd_id_pk on
    halodb.whodd_c_ingredient_cd (
        whodd_c_ingredient_cd_id
    );


-- sqlcl_snapshot {"hash":"1ca4016314d4a4346ad5d1ee193c8f4c60ce6c76","type":"INDEX","name":"IDX_WHODD_C_INGREDIENT_CD_ID_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_INGREDIENT_CD_ID_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_INGREDIENT_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_INGREDIENT_CD_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}