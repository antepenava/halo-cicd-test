create index halodb.idx_whodd_c_substance_cd_whodd_c_new_version_id_e on
    halodb.whodd_c_substance_cd (
        whodd_c_new_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"e56dc504d21e2c51d129c52c951af61d4fcae41d","type":"INDEX","name":"IDX_WHODD_C_SUBSTANCE_CD_WHODD_C_NEW_VERSION_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_SUBSTANCE_CD_WHODD_C_NEW_VERSION_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_SUBSTANCE_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_NEW_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}