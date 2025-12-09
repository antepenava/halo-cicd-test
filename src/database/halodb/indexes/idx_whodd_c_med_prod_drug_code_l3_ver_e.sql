create index halodb.idx_whodd_c_med_prod_drug_code_l3_ver_e on
    halodb.whodd_c_med_prod (
        drug_code_l3,
        whodd_c_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"a81f13b5c131302bba301a291bb0aa8fade94c40","type":"INDEX","name":"IDX_WHODD_C_MED_PROD_DRUG_CODE_L3_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_MED_PROD_DRUG_CODE_L3_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_MED_PROD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DRUG_CODE_L3</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}