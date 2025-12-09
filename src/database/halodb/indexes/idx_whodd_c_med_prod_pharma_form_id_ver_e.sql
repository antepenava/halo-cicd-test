create index halodb.idx_whodd_c_med_prod_pharma_form_id_ver_e on
    halodb.whodd_c_med_prod (
        pharma_form_id,
        whodd_c_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"fd0f3a9cb69b1d0ad8c62d0e7ef336cf3688356d","type":"INDEX","name":"IDX_WHODD_C_MED_PROD_PHARMA_FORM_ID_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_MED_PROD_PHARMA_FORM_ID_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_MED_PROD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PHARMA_FORM_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}