create index halodb.idx_whodd_c_med_prod_src_cntry_ver_e on
    halodb.whodd_c_med_prod (
        source_country,
        whodd_c_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"59eb85d517654bfa8ed0b4fdbefc6cf3463e4f76","type":"INDEX","name":"IDX_WHODD_C_MED_PROD_SRC_CNTRY_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_MED_PROD_SRC_CNTRY_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_MED_PROD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SOURCE_COUNTRY</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}