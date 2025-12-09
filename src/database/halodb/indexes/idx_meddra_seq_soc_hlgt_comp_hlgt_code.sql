create index halodb.idx_meddra_seq_soc_hlgt_comp_hlgt_code on
    halodb.meddra_seq_soc_hlgt_comp (
        hlgt_code
    );


-- sqlcl_snapshot {"hash":"78d24229e5534988e5fd2ab7277cb08ccb5c55ef","type":"INDEX","name":"IDX_MEDDRA_SEQ_SOC_HLGT_COMP_HLGT_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_SOC_HLGT_COMP_HLGT_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_SOC_HLGT_COMP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HLGT_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}