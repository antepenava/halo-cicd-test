create unique index halodb.idx_whodd_c_countries_pk on
    halodb.whodd_c_countries (
        whodd_c_countries_id
    );


-- sqlcl_snapshot {"hash":"f3c23c900ec8d6533095685dfcf58c97dfd62a17","type":"INDEX","name":"IDX_WHODD_C_COUNTRIES_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_COUNTRIES_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_COUNTRIES</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_COUNTRIES_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}