create index halodb.cidx_whodd_c_med_prod_ings_str_phf on
    halodb.whodd_c_med_prod (
        ings_str_phf
    )
        indextype is ctxsys.context;


-- sqlcl_snapshot {"hash":"2b51bcd810cd650dfae0df34635c1e5e0cd530b8","type":"INDEX","name":"CIDX_WHODD_C_MED_PROD_INGS_STR_PHF","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>CIDX_WHODD_C_MED_PROD_INGS_STR_PHF</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_MED_PROD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>INGS_STR_PHF</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <DOMAIN_INDEX_PROPERTIES>\n         <INDEXTYPE>\n            <SCHEMA>CTXSYS</SCHEMA>\n            <NAME>CONTEXT</NAME>\n         </INDEXTYPE>\n      </DOMAIN_INDEX_PROPERTIES>\n   </TABLE_INDEX>\n</INDEX>"}