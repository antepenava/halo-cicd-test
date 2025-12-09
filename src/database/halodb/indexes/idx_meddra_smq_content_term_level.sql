create index halodb.idx_meddra_smq_content_term_level on
    halodb.meddra_smq_content (
        term_level
    );


-- sqlcl_snapshot {"hash":"b6797ccee6bdfd48aefdd3e8b71153cdf4093cbf","type":"INDEX","name":"IDX_MEDDRA_SMQ_CONTENT_TERM_LEVEL","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SMQ_CONTENT_TERM_LEVEL</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SMQ_CONTENT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>TERM_LEVEL</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}