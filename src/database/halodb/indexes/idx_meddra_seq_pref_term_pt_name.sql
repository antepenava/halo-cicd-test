create index halodb.idx_meddra_seq_pref_term_pt_name on
    halodb.meddra_seq_pref_term (
        pt_name
    );


-- sqlcl_snapshot {"hash":"c3a7450e582b14a58cc003ff5e3e3a905c4bea3a","type":"INDEX","name":"IDX_MEDDRA_SEQ_PREF_TERM_PT_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_PREF_TERM_PT_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_PREF_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PT_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}