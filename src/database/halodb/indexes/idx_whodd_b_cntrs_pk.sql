create unique index halodb.idx_whodd_b_cntrs_pk on
    halodb.whodd_b_countries (
        whodd_b_countries_id
    );


-- sqlcl_snapshot {"hash":"2a8b55e9718476a6b4f10f7e5957a93ebdc9770e","type":"INDEX","name":"IDX_WHODD_B_CNTRS_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_CNTRS_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_COUNTRIES</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_B_COUNTRIES_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}