create index halodb.idx_meddra_hlgt_pref_term_mv_lang on
    halodb.meddra_hlgt_pref_term (
        meddra_version,
        language_code
    );


-- sqlcl_snapshot {"hash":"9f4895a1b015f277bfbe90b604d58a422fcad4a2","type":"INDEX","name":"IDX_MEDDRA_HLGT_PREF_TERM_MV_LANG","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_HLGT_PREF_TERM_MV_LANG</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_HLGT_PREF_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_VERSION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}