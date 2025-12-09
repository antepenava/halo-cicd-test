create index halodb.cidx_whodd_full_ingredient_tokens on
    halodb.whodd_c_full (
        ingredient_tokens
    )
        indextype is ctxsys.context;


-- sqlcl_snapshot {"hash":"be3bfd0d7fd15c8b8bc0892f224ca1e7916f584f","type":"INDEX","name":"CIDX_WHODD_FULL_INGREDIENT_TOKENS","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>CIDX_WHODD_FULL_INGREDIENT_TOKENS</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_FULL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>INGREDIENT_TOKENS</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <DOMAIN_INDEX_PROPERTIES>\n         <INDEXTYPE>\n            <SCHEMA>CTXSYS</SCHEMA>\n            <NAME>CONTEXT</NAME>\n         </INDEXTYPE>\n      </DOMAIN_INDEX_PROPERTIES>\n   </TABLE_INDEX>\n</INDEX>"}