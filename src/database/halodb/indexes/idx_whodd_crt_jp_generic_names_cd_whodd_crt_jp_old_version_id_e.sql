create index halodb.idx_whodd_crt_jp_generic_names_cd_whodd_crt_jp_old_version_id_e on
    halodb.whodd_crt_jp_generic_names_cd (
        whodd_crt_jp_old_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"c355336c81820c5ad1f409cd0a7063c0a780baff","type":"INDEX","name":"IDX_WHODD_CRT_JP_GENERIC_NAMES_CD_WHODD_CRT_JP_OLD_VERSION_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_CRT_JP_GENERIC_NAMES_CD_WHODD_CRT_JP_OLD_VERSION_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_CRT_JP_GENERIC_NAMES_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_CRT_JP_OLD_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}