create index halodb.idx_meddra_hierarchy_mv_lang_hlgt on
    halodb.meddra_hierarchy (
        meddra_version,
        language_code,
        hlgt_code
    );


-- sqlcl_snapshot {"hash":"ca332220a99bd7c44921626cd4ae6ca4ee8f13cb","type":"INDEX","name":"IDX_MEDDRA_HIERARCHY_MV_LANG_HLGT","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_HIERARCHY_MV_LANG_HLGT</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_HIERARCHY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_VERSION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>HLGT_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}