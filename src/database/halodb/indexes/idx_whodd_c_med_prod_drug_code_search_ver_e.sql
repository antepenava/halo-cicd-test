create index halodb.idx_whodd_c_med_prod_drug_code_search_ver_e on
    halodb.whodd_c_med_prod (
        drug_code_search,
        whodd_c_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"9358ecfbd13071e5a9086edd54e974694ec4b655","type":"INDEX","name":"IDX_WHODD_C_MED_PROD_DRUG_CODE_SEARCH_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_MED_PROD_DRUG_CODE_SEARCH_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_MED_PROD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DRUG_CODE_SEARCH</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}