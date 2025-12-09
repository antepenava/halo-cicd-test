create index halodb.idx_meddra_seq_hlgt_pref_term_mv_lang_hlgt_e on
    halodb.meddra_seq_hlgt_pref_term (
        meddra_version,
        language_code,
        hlgt_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"b2abacc00b38e042b14a294912360f5f0e57c326","type":"INDEX","name":"IDX_MEDDRA_SEQ_HLGT_PREF_TERM_MV_LANG_HLGT_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HLGT_PREF_TERM_MV_LANG_HLGT_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HLGT_PREF_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_VERSION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>HLGT_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}