create index halodb.idx_meddra_hlt_pref_term_mv_lang_hlt on
    halodb.meddra_hlt_pref_term (
        meddra_version,
        language_code,
        hlt_code
    );


-- sqlcl_snapshot {"hash":"6ac7a56eb7d8980e6f6b521ac1d3a375c97539a0","type":"INDEX","name":"IDX_MEDDRA_HLT_PREF_TERM_MV_LANG_HLT","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_HLT_PREF_TERM_MV_LANG_HLT</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_HLT_PREF_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_VERSION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>HLT_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}