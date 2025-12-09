create index halodb.cidx_idf_drug_comb_generic_name_kana on
    halodb.idf_drug_combined (
        generic_name_kana
    )
        indextype is ctxsys.context;


-- sqlcl_snapshot {"hash":"7bc26f8c44e7824309cd26c7bbd82d2c44983437","type":"INDEX","name":"CIDX_IDF_DRUG_COMB_GENERIC_NAME_KANA","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>CIDX_IDF_DRUG_COMB_GENERIC_NAME_KANA</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_DRUG_COMBINED</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GENERIC_NAME_KANA</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <DOMAIN_INDEX_PROPERTIES>\n         <INDEXTYPE>\n            <SCHEMA>CTXSYS</SCHEMA>\n            <NAME>CONTEXT</NAME>\n         </INDEXTYPE>\n      </DOMAIN_INDEX_PROPERTIES>\n   </TABLE_INDEX>\n</INDEX>"}