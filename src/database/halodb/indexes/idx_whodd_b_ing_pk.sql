create unique index halodb.idx_whodd_b_ing_pk on
    halodb.whodd_b_ingredients (
        whodd_b_ingredients_id
    );


-- sqlcl_snapshot {"hash":"4b3404a870f2a24f5b9f450cda86f627a8ab13e2","type":"INDEX","name":"IDX_WHODD_B_ING_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_ING_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_INGREDIENTS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_B_INGREDIENTS_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}