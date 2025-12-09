create index halodb.cidx_idf_drug_comb_all_names on
    halodb.idf_drug_combined (
        all_names
    )
        indextype is ctxsys.context;


-- sqlcl_snapshot {"hash":"a58b9d32dc8b9f306c0de5503da9a1af1f7689f1","type":"INDEX","name":"CIDX_IDF_DRUG_COMB_ALL_NAMES","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>CIDX_IDF_DRUG_COMB_ALL_NAMES</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_DRUG_COMBINED</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ALL_NAMES</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <DOMAIN_INDEX_PROPERTIES>\n         <INDEXTYPE>\n            <SCHEMA>CTXSYS</SCHEMA>\n            <NAME>CONTEXT</NAME>\n         </INDEXTYPE>\n      </DOMAIN_INDEX_PROPERTIES>\n   </TABLE_INDEX>\n</INDEX>"}