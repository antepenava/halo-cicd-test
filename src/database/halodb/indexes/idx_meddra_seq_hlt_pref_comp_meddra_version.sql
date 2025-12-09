create index halodb.idx_meddra_seq_hlt_pref_comp_meddra_version on
    halodb.meddra_seq_hlt_pref_comp (
        meddra_version
    );


-- sqlcl_snapshot {"hash":"f74590c3b91eac4803335a5d93760e44b3aec9cb","type":"INDEX","name":"IDX_MEDDRA_SEQ_HLT_PREF_COMP_MEDDRA_VERSION","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HLT_PREF_COMP_MEDDRA_VERSION</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HLT_PREF_COMP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_VERSION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}