create unique index halodb.idx_whodd_c_unit_l_pk on
    halodb.whodd_c_unit_l (
        whodd_c_unit_l_id
    );


-- sqlcl_snapshot {"hash":"4b4a2c89089a16ef24cec89f4f9c1e831d84f818","type":"INDEX","name":"IDX_WHODD_C_UNIT_L_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_UNIT_L_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_UNIT_L</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_UNIT_L_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}