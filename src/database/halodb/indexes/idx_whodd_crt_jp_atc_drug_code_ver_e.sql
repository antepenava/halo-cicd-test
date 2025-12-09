create index halodb.idx_whodd_crt_jp_atc_drug_code_ver_e on
    halodb.whodd_crt_jp_atc (
        drug_code,
        whodd_crt_jp_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"72985dd44ae171239c9b5cbd59440f99b83449ed","type":"INDEX","name":"IDX_WHODD_CRT_JP_ATC_DRUG_CODE_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_CRT_JP_ATC_DRUG_CODE_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_CRT_JP_ATC</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DRUG_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_CRT_JP_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}