create index halodb.idx_meddra_seq_low_level_term_llt_costart_sym on
    halodb.meddra_seq_low_level_term (
        llt_costart_sym
    );


-- sqlcl_snapshot {"hash":"bf83919187a4cb1a7b80e1cb3797bc59805e896b","type":"INDEX","name":"IDX_MEDDRA_SEQ_LOW_LEVEL_TERM_LLT_COSTART_SYM","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_LOW_LEVEL_TERM_LLT_COSTART_SYM</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_LOW_LEVEL_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LLT_COSTART_SYM</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}