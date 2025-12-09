create index halodb.idx_meddra_full_gender_specific_flag on
    halodb.meddra_full (
        gender_specific_flag
    );


-- sqlcl_snapshot {"hash":"0e510fed67d978e04f8206bc2b2147d394b1011b","type":"INDEX","name":"IDX_MEDDRA_FULL_GENDER_SPECIFIC_FLAG","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_FULL_GENDER_SPECIFIC_FLAG</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_FULL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GENDER_SPECIFIC_FLAG</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}