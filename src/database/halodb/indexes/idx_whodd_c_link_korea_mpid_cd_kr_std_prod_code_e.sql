create index halodb.idx_whodd_c_link_korea_mpid_cd_kr_std_prod_code_e on
    halodb.whodd_c_link_korea_mpid_cd (
        kr_std_prod_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"77f829adb630032586c13cc0ea49a16ac1dc9912","type":"INDEX","name":"IDX_WHODD_C_LINK_KOREA_MPID_CD_KR_STD_PROD_CODE_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_LINK_KOREA_MPID_CD_KR_STD_PROD_CODE_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_LINK_KOREA_MPID_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>KR_STD_PROD_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}