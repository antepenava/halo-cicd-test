create index halodb.idx_meddra_seq_hlgt_hlt_comp_h_h_action_code on
    halodb.meddra_seq_hlgt_hlt_comp (
        h_h_action_code
    );


-- sqlcl_snapshot {"hash":"be9a5c1d3a862fc19092267e184848628d8e5fa1","type":"INDEX","name":"IDX_MEDDRA_SEQ_HLGT_HLT_COMP_H_H_ACTION_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HLGT_HLT_COMP_H_H_ACTION_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HLGT_HLT_COMP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>H_H_ACTION_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}