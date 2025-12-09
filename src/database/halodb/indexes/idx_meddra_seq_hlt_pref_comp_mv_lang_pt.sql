create index halodb.idx_meddra_seq_hlt_pref_comp_mv_lang_pt on
    halodb.meddra_seq_hlt_pref_comp (
        meddra_version,
        language_code,
        pt_code
    );


-- sqlcl_snapshot {"hash":"c8f4ecebdc2a1758404230b0c4b2489ba44a9a9f","type":"INDEX","name":"IDX_MEDDRA_SEQ_HLT_PREF_COMP_MV_LANG_PT","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HLT_PREF_COMP_MV_LANG_PT</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HLT_PREF_COMP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_VERSION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>PT_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}