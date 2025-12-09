create unique index halodb.idx_whodd_c_med_prod_pk on
    halodb.whodd_c_med_prod (
        whodd_c_med_prod_id
    );


-- sqlcl_snapshot {"hash":"70ed4ae5520f09bb06581cd21a8d1806e9d190b0","type":"INDEX","name":"IDX_WHODD_C_MED_PROD_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_MED_PROD_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_MED_PROD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_MED_PROD_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}