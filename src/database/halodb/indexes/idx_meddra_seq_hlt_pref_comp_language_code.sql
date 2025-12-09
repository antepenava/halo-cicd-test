create index halodb.idx_meddra_seq_hlt_pref_comp_language_code on
    halodb.meddra_seq_hlt_pref_comp (
        language_code
    );


-- sqlcl_snapshot {"hash":"5466c19ebeb5dc2416af1a8b9d931e019e7f2733","type":"INDEX","name":"IDX_MEDDRA_SEQ_HLT_PREF_COMP_LANGUAGE_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HLT_PREF_COMP_LANGUAGE_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HLT_PREF_COMP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}