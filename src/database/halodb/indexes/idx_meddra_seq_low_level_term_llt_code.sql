create index halodb.idx_meddra_seq_low_level_term_llt_code on
    halodb.meddra_seq_low_level_term (
        llt_code
    );


-- sqlcl_snapshot {"hash":"b7c736cf1fd1e80830b896c4208956b05d56ca1f","type":"INDEX","name":"IDX_MEDDRA_SEQ_LOW_LEVEL_TERM_LLT_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_LOW_LEVEL_TERM_LLT_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_LOW_LEVEL_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LLT_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}