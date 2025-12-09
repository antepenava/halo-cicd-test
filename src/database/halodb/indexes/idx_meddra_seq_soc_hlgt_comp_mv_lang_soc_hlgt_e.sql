create index halodb.idx_meddra_seq_soc_hlgt_comp_mv_lang_soc_hlgt_e on
    halodb.meddra_seq_soc_hlgt_comp (
        meddra_version,
        language_code,
        soc_code,
        hlgt_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"7a95e08222cf4ffe939c4bb709ef407652f6b3de","type":"INDEX","name":"IDX_MEDDRA_SEQ_SOC_HLGT_COMP_MV_LANG_SOC_HLGT_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_SOC_HLGT_COMP_MV_LANG_SOC_HLGT_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_SOC_HLGT_COMP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_VERSION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SOC_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>HLGT_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}