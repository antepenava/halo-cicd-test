create index halodb.idx_whodd_b_manufacturers_cd_company_code_e on
    halodb.whodd_b_manufacturers_cd (
        company_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"10452a6a56f0cbc696c9c2f3055499dc6316d871","type":"INDEX","name":"IDX_WHODD_B_MANUFACTURERS_CD_COMPANY_CODE_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_MANUFACTURERS_CD_COMPANY_CODE_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_MANUFACTURERS_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>COMPANY_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}