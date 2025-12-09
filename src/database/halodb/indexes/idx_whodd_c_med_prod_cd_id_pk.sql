create unique index halodb.idx_whodd_c_med_prod_cd_id_pk on
    halodb.whodd_c_med_prod_cd (
        whodd_c_med_prod_cd_id
    );


-- sqlcl_snapshot {"hash":"a9d4637094b459ac3effb737b4cbda3f2604ef99","type":"INDEX","name":"IDX_WHODD_C_MED_PROD_CD_ID_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_MED_PROD_CD_ID_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_MED_PROD_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_MED_PROD_CD_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}