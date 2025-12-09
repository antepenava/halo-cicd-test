create index halodb.idx_meddra_soc_hlgt_comp_language_code on
    halodb.meddra_soc_hlgt_comp (
        language_code
    );


-- sqlcl_snapshot {"hash":"15f68f1c2a1d24e1ea6c26b149581e6ad0bc152d","type":"INDEX","name":"IDX_MEDDRA_SOC_HLGT_COMP_LANGUAGE_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SOC_HLGT_COMP_LANGUAGE_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SOC_HLGT_COMP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}