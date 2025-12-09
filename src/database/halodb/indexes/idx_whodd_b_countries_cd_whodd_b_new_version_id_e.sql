create index halodb.idx_whodd_b_countries_cd_whodd_b_new_version_id_e on
    halodb.whodd_b_countries_cd (
        whodd_b_new_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"df89662e8d1f51d2d94c94af00f27bada21f908b","type":"INDEX","name":"IDX_WHODD_B_COUNTRIES_CD_WHODD_B_NEW_VERSION_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_COUNTRIES_CD_WHODD_B_NEW_VERSION_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_COUNTRIES_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_B_NEW_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}