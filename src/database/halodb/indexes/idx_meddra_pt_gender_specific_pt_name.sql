create index halodb.idx_meddra_pt_gender_specific_pt_name on
    halodb.meddra_pt_gender_specific (
        pt_name
    );


-- sqlcl_snapshot {"hash":"d20890268b486ba60f26c4a1949fd2929845e4f1","type":"INDEX","name":"IDX_MEDDRA_PT_GENDER_SPECIFIC_PT_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_PT_GENDER_SPECIFIC_PT_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_PT_GENDER_SPECIFIC</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PT_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}