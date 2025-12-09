create index halodb.idx_whodd_c_pharma_prod_str_only_ver_e on
    halodb.whodd_c_pharma_prod (
        str_only,
        whodd_c_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"b9a807829c21f1cd960ca68cb0409bb2a111cd6c","type":"INDEX","name":"IDX_WHODD_C_PHARMA_PROD_STR_ONLY_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_PHARMA_PROD_STR_ONLY_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_PHARMA_PROD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>STR_ONLY</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}