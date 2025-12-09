create index halodb.idx_meddra_seq_pref_term_primary_hlt_code on
    halodb.meddra_seq_pref_term (
        primary_hlt_code
    );


-- sqlcl_snapshot {"hash":"e930416a9b6a5014019c37e6a495d293941a08a3","type":"INDEX","name":"IDX_MEDDRA_SEQ_PREF_TERM_PRIMARY_HLT_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_PREF_TERM_PRIMARY_HLT_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_PREF_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PRIMARY_HLT_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}