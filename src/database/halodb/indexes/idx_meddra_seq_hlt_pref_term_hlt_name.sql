create index halodb.idx_meddra_seq_hlt_pref_term_hlt_name on
    halodb.meddra_seq_hlt_pref_term (
        hlt_name
    );


-- sqlcl_snapshot {"hash":"6483574d550ed92682d02ae936421850a72d32eb","type":"INDEX","name":"IDX_MEDDRA_SEQ_HLT_PREF_TERM_HLT_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HLT_PREF_TERM_HLT_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HLT_PREF_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HLT_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}