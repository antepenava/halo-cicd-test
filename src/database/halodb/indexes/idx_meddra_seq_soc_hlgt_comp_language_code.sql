create index halodb.idx_meddra_seq_soc_hlgt_comp_language_code on
    halodb.meddra_seq_soc_hlgt_comp (
        language_code
    );


-- sqlcl_snapshot {"hash":"a802b1bde90a8a504ae70f7c495642356bee05e4","type":"INDEX","name":"IDX_MEDDRA_SEQ_SOC_HLGT_COMP_LANGUAGE_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_SOC_HLGT_COMP_LANGUAGE_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_SOC_HLGT_COMP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}