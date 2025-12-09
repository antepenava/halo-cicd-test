create index halodb.idx_whodd_c_pharma_prod_ings_str_phf_ver_e on
    halodb.whodd_c_pharma_prod (
        ings_str_phf,
        whodd_c_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"a4c286861e8a7bf99b8d2475228a276e54442c86","type":"INDEX","name":"IDX_WHODD_C_PHARMA_PROD_INGS_STR_PHF_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_PHARMA_PROD_INGS_STR_PHF_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_PHARMA_PROD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>INGS_STR_PHF</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}