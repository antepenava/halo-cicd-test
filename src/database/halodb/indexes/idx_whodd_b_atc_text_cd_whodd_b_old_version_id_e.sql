create index halodb.idx_whodd_b_atc_text_cd_whodd_b_old_version_id_e on
    halodb.whodd_b_atc_text_cd (
        whodd_b_old_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"ce5c9afe60862128b9eaa0bcda970c0fa0bc6584","type":"INDEX","name":"IDX_WHODD_B_ATC_TEXT_CD_WHODD_B_OLD_VERSION_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_ATC_TEXT_CD_WHODD_B_OLD_VERSION_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_ATC_TEXT_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_B_OLD_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}