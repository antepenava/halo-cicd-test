create index halodb.idx_whodd_b_substances_cd_substance_name_lang_code_e on
    halodb.whodd_b_substances_cd (
        substance_name_lang_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"fec3ea8afd79f7ed3a9fcbccc61164d67a8fb34f","type":"INDEX","name":"IDX_WHODD_B_SUBSTANCES_CD_SUBSTANCE_NAME_LANG_CODE_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_SUBSTANCES_CD_SUBSTANCE_NAME_LANG_CODE_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_SUBSTANCES_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SUBSTANCE_NAME_LANG_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}