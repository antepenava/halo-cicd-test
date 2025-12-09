create index halodb.idx_meddra_pref_term_pt_name on
    halodb.meddra_pref_term (
        pt_name
    );


-- sqlcl_snapshot {"hash":"9129c86110cdd0c8063051294dce0786330cf721","type":"INDEX","name":"IDX_MEDDRA_PREF_TERM_PT_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_PREF_TERM_PT_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_PREF_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PT_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}