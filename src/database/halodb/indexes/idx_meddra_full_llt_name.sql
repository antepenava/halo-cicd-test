create index halodb.idx_meddra_full_llt_name on
    halodb.meddra_full (
        llt_name
    );


-- sqlcl_snapshot {"hash":"97db0b7cb7d9938482ac5acb7a98375242743542","type":"INDEX","name":"IDX_MEDDRA_FULL_LLT_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_FULL_LLT_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_FULL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LLT_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}