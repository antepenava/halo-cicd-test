create index halodb.cidx_whodd_c_pharma_prod_ings_phf on
    halodb.whodd_c_pharma_prod (
        ings_phf
    )
        indextype is ctxsys.context;


-- sqlcl_snapshot {"hash":"bf3ff123ff85669ea4e66a472723d9693fb1f21a","type":"INDEX","name":"CIDX_WHODD_C_PHARMA_PROD_INGS_PHF","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>CIDX_WHODD_C_PHARMA_PROD_INGS_PHF</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_PHARMA_PROD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>INGS_PHF</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <DOMAIN_INDEX_PROPERTIES>\n         <INDEXTYPE>\n            <SCHEMA>CTXSYS</SCHEMA>\n            <NAME>CONTEXT</NAME>\n         </INDEXTYPE>\n      </DOMAIN_INDEX_PROPERTIES>\n   </TABLE_INDEX>\n</INDEX>"}