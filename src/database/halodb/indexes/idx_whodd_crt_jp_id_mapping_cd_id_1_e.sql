create index halodb.idx_whodd_crt_jp_id_mapping_cd_id_1_e on
    halodb.whodd_crt_jp_id_mapping_cd (
        id_1,
        entity_id
    );


-- sqlcl_snapshot {"hash":"1b56780bda9847bd83dde8361000d111cbd43811","type":"INDEX","name":"IDX_WHODD_CRT_JP_ID_MAPPING_CD_ID_1_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_CRT_JP_ID_MAPPING_CD_ID_1_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_CRT_JP_ID_MAPPING_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ID_1</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}