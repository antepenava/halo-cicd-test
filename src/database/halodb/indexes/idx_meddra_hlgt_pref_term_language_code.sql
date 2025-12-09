create index halodb.idx_meddra_hlgt_pref_term_language_code on
    halodb.meddra_hlgt_pref_term (
        language_code
    );


-- sqlcl_snapshot {"hash":"a1aae7700cd1072c24a01bbd6af6227a6164b544","type":"INDEX","name":"IDX_MEDDRA_HLGT_PREF_TERM_LANGUAGE_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_HLGT_PREF_TERM_LANGUAGE_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_HLGT_PREF_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}