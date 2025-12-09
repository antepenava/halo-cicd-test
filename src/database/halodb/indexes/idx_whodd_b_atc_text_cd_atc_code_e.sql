create index halodb.idx_whodd_b_atc_text_cd_atc_code_e on
    halodb.whodd_b_atc_text_cd (
        atc_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"5116e2d4c43b8ce88ee2cfe8f4c8bfa5463cb333","type":"INDEX","name":"IDX_WHODD_B_ATC_TEXT_CD_ATC_CODE_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_ATC_TEXT_CD_ATC_CODE_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_ATC_TEXT_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ATC_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}