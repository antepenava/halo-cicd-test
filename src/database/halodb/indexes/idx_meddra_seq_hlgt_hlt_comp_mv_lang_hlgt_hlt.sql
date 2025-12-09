create index halodb.idx_meddra_seq_hlgt_hlt_comp_mv_lang_hlgt_hlt on
    halodb.meddra_seq_hlgt_hlt_comp (
        meddra_version,
        language_code,
        hlgt_code,
        hlt_code
    );


-- sqlcl_snapshot {"hash":"ccad86188c84733c8dddf0449078999b957e7108","type":"INDEX","name":"IDX_MEDDRA_SEQ_HLGT_HLT_COMP_MV_LANG_HLGT_HLT","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HLGT_HLT_COMP_MV_LANG_HLGT_HLT</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HLGT_HLT_COMP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_VERSION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>HLGT_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>HLT_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}