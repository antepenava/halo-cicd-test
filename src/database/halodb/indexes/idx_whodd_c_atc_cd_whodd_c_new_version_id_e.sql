create index halodb.idx_whodd_c_atc_cd_whodd_c_new_version_id_e on
    halodb.whodd_c_atc_cd (
        whodd_c_new_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"5c0a52b0406225760c045743ca2447c39ec4b25c","type":"INDEX","name":"IDX_WHODD_C_ATC_CD_WHODD_C_NEW_VERSION_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_ATC_CD_WHODD_C_NEW_VERSION_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_ATC_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_NEW_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}