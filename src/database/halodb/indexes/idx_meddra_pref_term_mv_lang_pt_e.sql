create unique index halodb.idx_meddra_pref_term_mv_lang_pt_e on
    halodb.meddra_pref_term (
        meddra_version,
        language_code,
        pt_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"0ba768da7c230fc7867aec3bb695df4c0df3dd9f","type":"INDEX","name":"IDX_MEDDRA_PREF_TERM_MV_LANG_PT_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_PREF_TERM_MV_LANG_PT_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_PREF_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_VERSION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>PT_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}