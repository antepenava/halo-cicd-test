create index halodb.idx_whodd_crt_jp_id_mapping_cd_type_e on
    halodb.whodd_crt_jp_id_mapping_cd (
        cd_type,
        entity_id
    );


-- sqlcl_snapshot {"hash":"eb7c4270d6a612b7b0177f9099e3197f9f79c5b2","type":"INDEX","name":"IDX_WHODD_CRT_JP_ID_MAPPING_CD_TYPE_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_CRT_JP_ID_MAPPING_CD_TYPE_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_CRT_JP_ID_MAPPING_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>CD_TYPE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}