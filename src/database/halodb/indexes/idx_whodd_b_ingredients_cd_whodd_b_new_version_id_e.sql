create index halodb.idx_whodd_b_ingredients_cd_whodd_b_new_version_id_e on
    halodb.whodd_b_ingredients_cd (
        whodd_b_new_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"6121cd49251c38b06a9daf7f36c65450a58cb2ae","type":"INDEX","name":"IDX_WHODD_B_INGREDIENTS_CD_WHODD_B_NEW_VERSION_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_INGREDIENTS_CD_WHODD_B_NEW_VERSION_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_INGREDIENTS_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_B_NEW_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}