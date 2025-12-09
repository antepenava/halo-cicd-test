create index halodb.idx_meddra_pref_term_gender_specific_flag on
    halodb.meddra_pref_term (
        gender_specific_flag
    );


-- sqlcl_snapshot {"hash":"472085293318e975da254f406afa0fd71c974fdc","type":"INDEX","name":"IDX_MEDDRA_PREF_TERM_GENDER_SPECIFIC_FLAG","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_PREF_TERM_GENDER_SPECIFIC_FLAG</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_PREF_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GENDER_SPECIFIC_FLAG</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}