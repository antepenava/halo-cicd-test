create index halodb.idx_meddra_smq_content_term_category_u on
    halodb.meddra_smq_content ( upper(term_category) );


-- sqlcl_snapshot {"hash":"992c334e6220ee891fcf1add6e0c7bf8ecd5c0de","type":"INDEX","name":"IDX_MEDDRA_SMQ_CONTENT_TERM_CATEGORY_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SMQ_CONTENT_TERM_CATEGORY_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SMQ_CONTENT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"TERM_CATEGORY\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}