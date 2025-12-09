create index halodb.idx_meddra_seq_low_level_term_mv on
    halodb.meddra_seq_low_level_term (
        meddra_version
    );


-- sqlcl_snapshot {"hash":"3590c10abbe9733725fa5493e7c24f686c2c5628","type":"INDEX","name":"IDX_MEDDRA_SEQ_LOW_LEVEL_TERM_MV","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_LOW_LEVEL_TERM_MV</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_LOW_LEVEL_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_VERSION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}