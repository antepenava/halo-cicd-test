create index halodb.idx_meddra_low_level_term_mv_lang_llt_e on
    halodb.meddra_low_level_term (
        meddra_version,
        language_code,
        llt_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"fdc8fe57d77e11a0f0b7028ba0041571ced93d62","type":"INDEX","name":"IDX_MEDDRA_LOW_LEVEL_TERM_MV_LANG_LLT_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_LOW_LEVEL_TERM_MV_LANG_LLT_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_LOW_LEVEL_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_VERSION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LLT_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}