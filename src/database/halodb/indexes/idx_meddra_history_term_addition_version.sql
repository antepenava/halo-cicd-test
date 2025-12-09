create index halodb.idx_meddra_history_term_addition_version on
    halodb.meddra_history (
        term_addition_version
    );


-- sqlcl_snapshot {"hash":"2ce8bc00945e41141f3ed365ee3b7b878967a086","type":"INDEX","name":"IDX_MEDDRA_HISTORY_TERM_ADDITION_VERSION","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_HISTORY_TERM_ADDITION_VERSION</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_HISTORY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>TERM_ADDITION_VERSION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}