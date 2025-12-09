create index halodb.idx_meddra_seq_pref_term_gender_specific_flag on
    halodb.meddra_seq_pref_term (
        gender_specific_flag
    );


-- sqlcl_snapshot {"hash":"df6757880d7cb9c6c97f6e06f8ff3108487f3cc7","type":"INDEX","name":"IDX_MEDDRA_SEQ_PREF_TERM_GENDER_SPECIFIC_FLAG","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_PREF_TERM_GENDER_SPECIFIC_FLAG</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_PREF_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GENDER_SPECIFIC_FLAG</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}