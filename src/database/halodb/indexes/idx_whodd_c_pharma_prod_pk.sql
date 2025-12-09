create unique index halodb.idx_whodd_c_pharma_prod_pk on
    halodb.whodd_c_pharma_prod (
        whodd_c_pharma_prod_id
    );


-- sqlcl_snapshot {"hash":"1734cfd24dfdec11c933a23669bbc765a1f57090","type":"INDEX","name":"IDX_WHODD_C_PHARMA_PROD_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_PHARMA_PROD_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_PHARMA_PROD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_PHARMA_PROD_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}