create unique index halodb.idx_whodd_crt_jp_id_mapping_id12_mt12_ver_e on
    halodb.whodd_crt_jp_id_mapping (
        id_1,
        id_2,
        id_mapping_type_1,
        id_mapping_type_2,
        whodd_crt_jp_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"f7b5e108bf650225824d7dd4b6ffb9c7551f0d40","type":"INDEX","name":"IDX_WHODD_CRT_JP_ID_MAPPING_ID12_MT12_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_CRT_JP_ID_MAPPING_ID12_MT12_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_CRT_JP_ID_MAPPING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ID_1</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ID_2</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ID_MAPPING_TYPE_1</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ID_MAPPING_TYPE_2</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_CRT_JP_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}