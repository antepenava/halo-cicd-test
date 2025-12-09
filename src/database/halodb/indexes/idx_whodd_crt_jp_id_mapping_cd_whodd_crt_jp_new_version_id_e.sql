create index halodb.idx_whodd_crt_jp_id_mapping_cd_whodd_crt_jp_new_version_id_e on
    halodb.whodd_crt_jp_id_mapping_cd (
        whodd_crt_jp_new_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"3ba2adb8d2ec2ac71b772cb7a966271a6e410bf8","type":"INDEX","name":"IDX_WHODD_CRT_JP_ID_MAPPING_CD_WHODD_CRT_JP_NEW_VERSION_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_CRT_JP_ID_MAPPING_CD_WHODD_CRT_JP_NEW_VERSION_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_CRT_JP_ID_MAPPING_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_CRT_JP_NEW_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}