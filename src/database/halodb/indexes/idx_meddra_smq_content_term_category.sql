create index halodb.idx_meddra_smq_content_term_category on
    halodb.meddra_smq_content (
        term_category
    );


-- sqlcl_snapshot {"hash":"8d65b9c9b8214b1335dfa4adedb4e3ed4d5d42be","type":"INDEX","name":"IDX_MEDDRA_SMQ_CONTENT_TERM_CATEGORY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SMQ_CONTENT_TERM_CATEGORY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SMQ_CONTENT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>TERM_CATEGORY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}