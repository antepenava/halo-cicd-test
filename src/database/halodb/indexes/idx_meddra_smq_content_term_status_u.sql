create index halodb.idx_meddra_smq_content_term_status_u on
    halodb.meddra_smq_content ( upper(term_status) );


-- sqlcl_snapshot {"hash":"d5db511478bc4440a06e295891899573a73788f1","type":"INDEX","name":"IDX_MEDDRA_SMQ_CONTENT_TERM_STATUS_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SMQ_CONTENT_TERM_STATUS_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SMQ_CONTENT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"TERM_STATUS\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}