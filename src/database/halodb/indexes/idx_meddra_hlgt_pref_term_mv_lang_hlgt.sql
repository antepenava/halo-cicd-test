create index halodb.idx_meddra_hlgt_pref_term_mv_lang_hlgt on
    halodb.meddra_hlgt_pref_term (
        meddra_version,
        language_code,
        hlgt_code
    );


-- sqlcl_snapshot {"hash":"34a96a831d10921e8280356cc50fe6f0fd437304","type":"INDEX","name":"IDX_MEDDRA_HLGT_PREF_TERM_MV_LANG_HLGT","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_HLGT_PREF_TERM_MV_LANG_HLGT</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_HLGT_PREF_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_VERSION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>HLGT_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}