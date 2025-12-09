create index halodb.idx_meddra_seq_hlgt_hlt_comp_hlt_code on
    halodb.meddra_seq_hlgt_hlt_comp (
        hlt_code
    );


-- sqlcl_snapshot {"hash":"5ad86f3aa40707b9151762bc6c4fcfd0ddaf66a7","type":"INDEX","name":"IDX_MEDDRA_SEQ_HLGT_HLT_COMP_HLT_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HLGT_HLT_COMP_HLT_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HLGT_HLT_COMP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HLT_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}