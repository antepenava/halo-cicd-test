create index halodb.idx_meddra_seq_low_level_term_pt_code on
    halodb.meddra_seq_low_level_term (
        pt_code
    );


-- sqlcl_snapshot {"hash":"7c6a79aeb4f750c8b7bbb88d1565beb96e3bd94e","type":"INDEX","name":"IDX_MEDDRA_SEQ_LOW_LEVEL_TERM_PT_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_LOW_LEVEL_TERM_PT_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_LOW_LEVEL_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PT_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}