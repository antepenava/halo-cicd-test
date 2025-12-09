create index halodb.idx_meddra_pt_gender_specific_pt_name_u on
    halodb.meddra_pt_gender_specific ( upper(pt_name) );


-- sqlcl_snapshot {"hash":"61f86ea202cdfe2017b873f2371d80b427b534ac","type":"INDEX","name":"IDX_MEDDRA_PT_GENDER_SPECIFIC_PT_NAME_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_PT_GENDER_SPECIFIC_PT_NAME_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_PT_GENDER_SPECIFIC</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"PT_NAME\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}