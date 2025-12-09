create index halodb.idx_meddra_smq_content_term_last_modified_version_u on
    halodb.meddra_smq_content ( upper(term_last_modified_version) );


-- sqlcl_snapshot {"hash":"7274313f4fb8526c00c6dc8a9ba8eeb86cda5b94","type":"INDEX","name":"IDX_MEDDRA_SMQ_CONTENT_TERM_LAST_MODIFIED_VERSION_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SMQ_CONTENT_TERM_LAST_MODIFIED_VERSION_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SMQ_CONTENT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"TERM_LAST_MODIFIED_VERSION\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}