create index halodb.idx_meddra_seq_hlgt_hlt_comp_mv_lang_hlt on
    halodb.meddra_seq_hlgt_hlt_comp (
        meddra_version,
        language_code,
        hlt_code
    );


-- sqlcl_snapshot {"hash":"8bf6b73a794afd297598007628b2e0337a2d0445","type":"INDEX","name":"IDX_MEDDRA_SEQ_HLGT_HLT_COMP_MV_LANG_HLT","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HLGT_HLT_COMP_MV_LANG_HLT</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HLGT_HLT_COMP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_VERSION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>HLT_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}