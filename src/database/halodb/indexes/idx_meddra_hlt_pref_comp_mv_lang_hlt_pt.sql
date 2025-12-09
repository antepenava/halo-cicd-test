create index halodb.idx_meddra_hlt_pref_comp_mv_lang_hlt_pt on
    halodb.meddra_hlt_pref_comp (
        meddra_version,
        language_code,
        hlt_code,
        pt_code
    );


-- sqlcl_snapshot {"hash":"ad519110f5c0ac9075d78729d50875be7c2d843c","type":"INDEX","name":"IDX_MEDDRA_HLT_PREF_COMP_MV_LANG_HLT_PT","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_HLT_PREF_COMP_MV_LANG_HLT_PT</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_HLT_PREF_COMP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_VERSION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>HLT_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>PT_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}