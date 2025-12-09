create index halodb.idx_whodd_c_med_prod_mah_u_ver_e on
    halodb.whodd_c_med_prod ( upper(marketing_auth_holder),
        whodd_c_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"302aee880d4e655bd1a7b68baa0e05cfde98da95","type":"INDEX","name":"IDX_WHODD_C_MED_PROD_MAH_U_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_MED_PROD_MAH_U_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_MED_PROD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"MARKETING_AUTH_HOLDER\")</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}