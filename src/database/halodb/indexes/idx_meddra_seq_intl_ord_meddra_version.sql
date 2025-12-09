create index halodb.idx_meddra_seq_intl_ord_meddra_version on
    halodb.meddra_seq_intl_ord (
        meddra_version
    );


-- sqlcl_snapshot {"hash":"d0c2a3e3c73f1f3fc224ac21e8a2e56e71d5bacd","type":"INDEX","name":"IDX_MEDDRA_SEQ_INTL_ORD_MEDDRA_VERSION","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_INTL_ORD_MEDDRA_VERSION</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_INTL_ORD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_VERSION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}