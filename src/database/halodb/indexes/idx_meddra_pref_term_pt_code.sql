create index halodb.idx_meddra_pref_term_pt_code on
    halodb.meddra_pref_term (
        pt_code
    );


-- sqlcl_snapshot {"hash":"3f6009beedd9cf611e5cd771d92080dc3827d70c","type":"INDEX","name":"IDX_MEDDRA_PREF_TERM_PT_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_PREF_TERM_PT_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_PREF_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PT_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}