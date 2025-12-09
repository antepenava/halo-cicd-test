create index halodb.idx_whodd_crt_jp_generic_names_cd_drug_code_e on
    halodb.whodd_crt_jp_generic_names_cd (
        drug_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"931aaf04c44d491a7ac5dc20ee084e304d06f8bc","type":"INDEX","name":"IDX_WHODD_CRT_JP_GENERIC_NAMES_CD_DRUG_CODE_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_CRT_JP_GENERIC_NAMES_CD_DRUG_CODE_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_CRT_JP_GENERIC_NAMES_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DRUG_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}