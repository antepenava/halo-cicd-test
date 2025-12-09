create index halodb.idx_whodd_crt_jp_id_mapping_id2_ver_e on
    halodb.whodd_crt_jp_id_mapping (
        id_2,
        whodd_crt_jp_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"dbb0f9dbe8f3f75f658d77b1982c47bad443bd1a","type":"INDEX","name":"IDX_WHODD_CRT_JP_ID_MAPPING_ID2_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_CRT_JP_ID_MAPPING_ID2_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_CRT_JP_ID_MAPPING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ID_2</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_CRT_JP_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}