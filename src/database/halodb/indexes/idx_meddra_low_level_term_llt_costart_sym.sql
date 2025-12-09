create index halodb.idx_meddra_low_level_term_llt_costart_sym on
    halodb.meddra_low_level_term (
        llt_costart_sym
    );


-- sqlcl_snapshot {"hash":"18de24b056b9b1752c3ae3396d4ff4f6ae605cfb","type":"INDEX","name":"IDX_MEDDRA_LOW_LEVEL_TERM_LLT_COSTART_SYM","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_LOW_LEVEL_TERM_LLT_COSTART_SYM</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_LOW_LEVEL_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LLT_COSTART_SYM</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}