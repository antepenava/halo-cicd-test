create index halodb.idx_meddra_smq_content_smq_code on
    halodb.meddra_smq_content (
        smq_code
    );


-- sqlcl_snapshot {"hash":"1ea9d7aec2cd7af91883761f1e0deabbae00b755","type":"INDEX","name":"IDX_MEDDRA_SMQ_CONTENT_SMQ_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SMQ_CONTENT_SMQ_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SMQ_CONTENT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SMQ_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}