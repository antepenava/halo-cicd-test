create index halodb.idx_meddra_seq_soc_hlgt_comp_soc_code on
    halodb.meddra_seq_soc_hlgt_comp (
        soc_code
    );


-- sqlcl_snapshot {"hash":"dceeba3cd98b6f9b4432ed8499ed47545c27ef73","type":"INDEX","name":"IDX_MEDDRA_SEQ_SOC_HLGT_COMP_SOC_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_SOC_HLGT_COMP_SOC_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_SOC_HLGT_COMP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SOC_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}