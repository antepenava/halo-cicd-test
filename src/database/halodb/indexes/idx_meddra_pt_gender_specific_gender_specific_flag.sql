create index halodb.idx_meddra_pt_gender_specific_gender_specific_flag on
    halodb.meddra_pt_gender_specific (
        gender_specific_flag
    );


-- sqlcl_snapshot {"hash":"06aee5746f86cd836176f93fc9ae8d17a2084db5","type":"INDEX","name":"IDX_MEDDRA_PT_GENDER_SPECIFIC_GENDER_SPECIFIC_FLAG","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_PT_GENDER_SPECIFIC_GENDER_SPECIFIC_FLAG</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_PT_GENDER_SPECIFIC</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GENDER_SPECIFIC_FLAG</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}