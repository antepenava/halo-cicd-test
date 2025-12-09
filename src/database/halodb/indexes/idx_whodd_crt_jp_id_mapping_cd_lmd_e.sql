create index halodb.idx_whodd_crt_jp_id_mapping_cd_lmd_e on
    halodb.whodd_crt_jp_id_mapping_cd (
        last_modified_date,
        entity_id
    );


-- sqlcl_snapshot {"hash":"0de11ab4ed18389fe4f880d91494f23ad64e20f4","type":"INDEX","name":"IDX_WHODD_CRT_JP_ID_MAPPING_CD_LMD_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_CRT_JP_ID_MAPPING_CD_LMD_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_CRT_JP_ID_MAPPING_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}