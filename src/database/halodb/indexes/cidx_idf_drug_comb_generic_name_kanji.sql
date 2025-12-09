create index halodb.cidx_idf_drug_comb_generic_name_kanji on
    halodb.idf_drug_combined (
        generic_name_kanji
    )
        indextype is ctxsys.context;


-- sqlcl_snapshot {"hash":"17e9d919b03c1d9e76fcb8296bb84db979918efa","type":"INDEX","name":"CIDX_IDF_DRUG_COMB_GENERIC_NAME_KANJI","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>CIDX_IDF_DRUG_COMB_GENERIC_NAME_KANJI</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_DRUG_COMBINED</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GENERIC_NAME_KANJI</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <DOMAIN_INDEX_PROPERTIES>\n         <INDEXTYPE>\n            <SCHEMA>CTXSYS</SCHEMA>\n            <NAME>CONTEXT</NAME>\n         </INDEXTYPE>\n      </DOMAIN_INDEX_PROPERTIES>\n   </TABLE_INDEX>\n</INDEX>"}