create index halodb.idx_whodd_crt_jp_id_type_cd_id_mapping_type_e on
    halodb.whodd_crt_jp_id_type_cd (
        id_mapping_type,
        entity_id
    );


-- sqlcl_snapshot {"hash":"6cde7244188aa1464dc2b7b9fad3e7a7c2316bd2","type":"INDEX","name":"IDX_WHODD_CRT_JP_ID_TYPE_CD_ID_MAPPING_TYPE_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_CRT_JP_ID_TYPE_CD_ID_MAPPING_TYPE_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_CRT_JP_ID_TYPE_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ID_MAPPING_TYPE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}