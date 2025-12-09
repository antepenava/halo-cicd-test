create index halodb.idx_meddra_smq_content_term_addition_version_u on
    halodb.meddra_smq_content ( upper(term_addition_version) );


-- sqlcl_snapshot {"hash":"8ce844f69335f34d3cdab4068a424e68cd34d7d7","type":"INDEX","name":"IDX_MEDDRA_SMQ_CONTENT_TERM_ADDITION_VERSION_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SMQ_CONTENT_TERM_ADDITION_VERSION_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SMQ_CONTENT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"TERM_ADDITION_VERSION\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}