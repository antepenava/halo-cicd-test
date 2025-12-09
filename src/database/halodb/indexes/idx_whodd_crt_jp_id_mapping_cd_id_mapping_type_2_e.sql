create index halodb.idx_whodd_crt_jp_id_mapping_cd_id_mapping_type_2_e on
    halodb.whodd_crt_jp_id_mapping_cd (
        id_mapping_type_2,
        entity_id
    );


-- sqlcl_snapshot {"hash":"7b1dc562033a7951202837109c52f336e5482a52","type":"INDEX","name":"IDX_WHODD_CRT_JP_ID_MAPPING_CD_ID_MAPPING_TYPE_2_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_CRT_JP_ID_MAPPING_CD_ID_MAPPING_TYPE_2_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_CRT_JP_ID_MAPPING_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ID_MAPPING_TYPE_2</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}