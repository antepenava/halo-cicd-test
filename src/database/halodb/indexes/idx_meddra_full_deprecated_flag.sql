create index halodb.idx_meddra_full_deprecated_flag on
    halodb.meddra_full (
        llt_deprecated_flag
    );


-- sqlcl_snapshot {"hash":"2a79ec8c432b79358eaa947e82d2440d8b733745","type":"INDEX","name":"IDX_MEDDRA_FULL_DEPRECATED_FLAG","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_FULL_DEPRECATED_FLAG</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_FULL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LLT_DEPRECATED_FLAG</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}