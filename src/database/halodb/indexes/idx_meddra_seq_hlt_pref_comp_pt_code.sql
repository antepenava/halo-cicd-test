create index halodb.idx_meddra_seq_hlt_pref_comp_pt_code on
    halodb.meddra_seq_hlt_pref_comp (
        pt_code
    );


-- sqlcl_snapshot {"hash":"950b5ba21742fbe07fc7173c9e67e2f5a4c9c564","type":"INDEX","name":"IDX_MEDDRA_SEQ_HLT_PREF_COMP_PT_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HLT_PREF_COMP_PT_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HLT_PREF_COMP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PT_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}