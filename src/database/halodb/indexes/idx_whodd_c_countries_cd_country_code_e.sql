create index halodb.idx_whodd_c_countries_cd_country_code_e on
    halodb.whodd_c_countries_cd (
        country_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"5972dd80b82072d25d16f0fdcca6bfe1e13a3651","type":"INDEX","name":"IDX_WHODD_C_COUNTRIES_CD_COUNTRY_CODE_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_COUNTRIES_CD_COUNTRY_CODE_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_COUNTRIES_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>COUNTRY_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}