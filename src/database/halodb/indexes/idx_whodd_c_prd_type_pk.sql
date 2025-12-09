create unique index halodb.idx_whodd_c_prd_type_pk on
    halodb.whodd_c_prod_type (
        whodd_c_prod_type_id
    );


-- sqlcl_snapshot {"hash":"5acfa34ecd16887854644b630556ce00bb3c6cae","type":"INDEX","name":"IDX_WHODD_C_PRD_TYPE_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_PRD_TYPE_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_PROD_TYPE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_PROD_TYPE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}