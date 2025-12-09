create index halodb.idx_meddra_full_all_names on
    halodb.meddra_full (
        all_names
    );


-- sqlcl_snapshot {"hash":"2c3a8fbd96376d0edbd67b3bc546d12f814619d9","type":"INDEX","name":"IDX_MEDDRA_FULL_ALL_NAMES","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_FULL_ALL_NAMES</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_FULL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ALL_NAMES</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}