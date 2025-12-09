create index halodb.idx_meddra_seq_soc_hlgt_comp_mv_lang_soc on
    halodb.meddra_seq_soc_hlgt_comp (
        meddra_version,
        language_code,
        soc_code
    );


-- sqlcl_snapshot {"hash":"3a00780e4e77c7e9ed7ed6c28aea2a82e115c29a","type":"INDEX","name":"IDX_MEDDRA_SEQ_SOC_HLGT_COMP_MV_LANG_SOC","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_SOC_HLGT_COMP_MV_LANG_SOC</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_SOC_HLGT_COMP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_VERSION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SOC_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}