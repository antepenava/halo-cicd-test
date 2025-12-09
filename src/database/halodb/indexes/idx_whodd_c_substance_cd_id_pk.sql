create unique index halodb.idx_whodd_c_substance_cd_id_pk on
    halodb.whodd_c_substance_cd (
        whodd_c_substance_cd_id
    );


-- sqlcl_snapshot {"hash":"40b8385a8ade0a0f4038f8b2e7593702a183e3d5","type":"INDEX","name":"IDX_WHODD_C_SUBSTANCE_CD_ID_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_SUBSTANCE_CD_ID_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_SUBSTANCE_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_SUBSTANCE_CD_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}