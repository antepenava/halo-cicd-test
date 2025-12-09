create index halodb.idx_meddra_hlt_pref_comp_pt_code on
    halodb.meddra_hlt_pref_comp (
        pt_code
    );


-- sqlcl_snapshot {"hash":"55a2c77689995cbf3f1edd8d27be4ffa2411fd5b","type":"INDEX","name":"IDX_MEDDRA_HLT_PREF_COMP_PT_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_HLT_PREF_COMP_PT_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_HLT_PREF_COMP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PT_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}