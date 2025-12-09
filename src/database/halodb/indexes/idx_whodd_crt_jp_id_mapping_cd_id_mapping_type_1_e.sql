create index halodb.idx_whodd_crt_jp_id_mapping_cd_id_mapping_type_1_e on
    halodb.whodd_crt_jp_id_mapping_cd (
        id_mapping_type_1,
        entity_id
    );


-- sqlcl_snapshot {"hash":"c7910618b219130f1f252de135c59c6195faad45","type":"INDEX","name":"IDX_WHODD_CRT_JP_ID_MAPPING_CD_ID_MAPPING_TYPE_1_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_CRT_JP_ID_MAPPING_CD_ID_MAPPING_TYPE_1_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_CRT_JP_ID_MAPPING_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ID_MAPPING_TYPE_1</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}