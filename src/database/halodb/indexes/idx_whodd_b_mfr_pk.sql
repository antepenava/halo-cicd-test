create unique index halodb.idx_whodd_b_mfr_pk on
    halodb.whodd_b_manufacturers (
        whodd_b_manufacturers_id
    );


-- sqlcl_snapshot {"hash":"c8eac311a5bf07c958d46c500de14178c7e6394c","type":"INDEX","name":"IDX_WHODD_B_MFR_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_MFR_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_MANUFACTURERS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_B_MANUFACTURERS_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}