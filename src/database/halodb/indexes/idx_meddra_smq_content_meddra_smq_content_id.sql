create index halodb.idx_meddra_smq_content_meddra_smq_content_id on
    halodb.meddra_smq_content (
        meddra_smq_content_id
    );


-- sqlcl_snapshot {"hash":"b0e695f0b4338f60e2f1e56d7d2d1d9599d8a620","type":"INDEX","name":"IDX_MEDDRA_SMQ_CONTENT_MEDDRA_SMQ_CONTENT_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SMQ_CONTENT_MEDDRA_SMQ_CONTENT_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SMQ_CONTENT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_SMQ_CONTENT_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}