create index halodb.idx_meddra_smq_content_mv_lang_smq_tc on
    halodb.meddra_smq_content (
        meddra_version,
        language_code,
        smq_code,
        term_code
    );


-- sqlcl_snapshot {"hash":"6132395b5bfaf325982a85bd990978b9151884be","type":"INDEX","name":"IDX_MEDDRA_SMQ_CONTENT_MV_LANG_SMQ_TC","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SMQ_CONTENT_MV_LANG_SMQ_TC</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SMQ_CONTENT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_VERSION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SMQ_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>TERM_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}