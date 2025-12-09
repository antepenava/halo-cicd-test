create index halodb.idx_whodd_crt_jp_id_mapping_cd_dictionary_type_e on
    halodb.whodd_crt_jp_id_mapping_cd (
        dictionary_type,
        entity_id
    );


-- sqlcl_snapshot {"hash":"76fc63d804677a8aa587bdbe3a3015ce8601db13","type":"INDEX","name":"IDX_WHODD_CRT_JP_ID_MAPPING_CD_DICTIONARY_TYPE_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_CRT_JP_ID_MAPPING_CD_DICTIONARY_TYPE_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_CRT_JP_ID_MAPPING_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DICTIONARY_TYPE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}