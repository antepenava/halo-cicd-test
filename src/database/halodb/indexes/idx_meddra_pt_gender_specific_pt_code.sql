create index halodb.idx_meddra_pt_gender_specific_pt_code on
    halodb.meddra_pt_gender_specific (
        pt_code
    );


-- sqlcl_snapshot {"hash":"b7a8af8041011a353e8021bdd91adebdb4247c3c","type":"INDEX","name":"IDX_MEDDRA_PT_GENDER_SPECIFIC_PT_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_PT_GENDER_SPECIFIC_PT_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_PT_GENDER_SPECIFIC</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PT_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}