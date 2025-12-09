create index halodb.idx_meddra_smq_content_meddra_version on
    halodb.meddra_smq_content (
        meddra_version
    );


-- sqlcl_snapshot {"hash":"d4527a3b56a11b87a1e8a15e49d38d08cac3ca8f","type":"INDEX","name":"IDX_MEDDRA_SMQ_CONTENT_MEDDRA_VERSION","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SMQ_CONTENT_MEDDRA_VERSION</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SMQ_CONTENT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_VERSION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}