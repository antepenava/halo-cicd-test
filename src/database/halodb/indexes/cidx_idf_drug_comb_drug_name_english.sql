create index halodb.cidx_idf_drug_comb_drug_name_english on
    halodb.idf_drug_combined (
        drug_name_english
    )
        indextype is ctxsys.context;


-- sqlcl_snapshot {"hash":"413ef205d8ed787d960b4426d775e22f5d4bf8ae","type":"INDEX","name":"CIDX_IDF_DRUG_COMB_DRUG_NAME_ENGLISH","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>CIDX_IDF_DRUG_COMB_DRUG_NAME_ENGLISH</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_DRUG_COMBINED</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DRUG_NAME_ENGLISH</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <DOMAIN_INDEX_PROPERTIES>\n         <INDEXTYPE>\n            <SCHEMA>CTXSYS</SCHEMA>\n            <NAME>CONTEXT</NAME>\n         </INDEXTYPE>\n      </DOMAIN_INDEX_PROPERTIES>\n   </TABLE_INDEX>\n</INDEX>"}