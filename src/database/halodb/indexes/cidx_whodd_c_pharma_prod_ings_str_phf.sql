create index halodb.cidx_whodd_c_pharma_prod_ings_str_phf on
    halodb.whodd_c_pharma_prod (
        ings_str_phf
    )
        indextype is ctxsys.context;


-- sqlcl_snapshot {"hash":"a8ae963378d901c8706b205f85184f8fbfdb7757","type":"INDEX","name":"CIDX_WHODD_C_PHARMA_PROD_INGS_STR_PHF","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>CIDX_WHODD_C_PHARMA_PROD_INGS_STR_PHF</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_PHARMA_PROD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>INGS_STR_PHF</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <DOMAIN_INDEX_PROPERTIES>\n         <INDEXTYPE>\n            <SCHEMA>CTXSYS</SCHEMA>\n            <NAME>CONTEXT</NAME>\n         </INDEXTYPE>\n      </DOMAIN_INDEX_PROPERTIES>\n   </TABLE_INDEX>\n</INDEX>"}