create unique index halodb.idx_whodd_c_ref_pk on
    halodb.whodd_c_reference (
        whodd_c_reference_id
    );


-- sqlcl_snapshot {"hash":"dee6ad269fabfef8fba7d2ae52652d3e1ebb3dfa","type":"INDEX","name":"IDX_WHODD_C_REF_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_REF_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_REFERENCE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_REFERENCE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}