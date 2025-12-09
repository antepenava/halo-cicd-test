create index halodb.idx_whodd_b_atc_clas_off_atc_code_ver_e on
    halodb.whodd_b_atc_classification (
        official_atc_code,
        whodd_b_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"1c390c07df7b835b7404cbff24c24b3e3a1562b3","type":"INDEX","name":"IDX_WHODD_B_ATC_CLAS_OFF_ATC_CODE_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_ATC_CLAS_OFF_ATC_CODE_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_ATC_CLASSIFICATION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>OFFICIAL_ATC_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_B_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}