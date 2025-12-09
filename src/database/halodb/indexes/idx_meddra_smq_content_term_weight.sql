create index halodb.idx_meddra_smq_content_term_weight on
    halodb.meddra_smq_content (
        term_weight
    );


-- sqlcl_snapshot {"hash":"5847d0197a11c60c9488975f9b5647cebe3859c6","type":"INDEX","name":"IDX_MEDDRA_SMQ_CONTENT_TERM_WEIGHT","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SMQ_CONTENT_TERM_WEIGHT</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SMQ_CONTENT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>TERM_WEIGHT</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}