create unique index halodb.idx_whodd_c_prod_type_cd_id_pk on
    halodb.whodd_c_prod_type_cd (
        whodd_c_prod_type_cd_id
    );


-- sqlcl_snapshot {"hash":"e6e26bd23998c55713581f6fe5efe7821b039ce2","type":"INDEX","name":"IDX_WHODD_C_PROD_TYPE_CD_ID_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_PROD_TYPE_CD_ID_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_PROD_TYPE_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_PROD_TYPE_CD_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}