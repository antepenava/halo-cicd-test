create index halodb.idx_meddra_pt_gender_specific_pt_code_e on
    halodb.meddra_pt_gender_specific (
        pt_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"93cef9e2f72b976e9f78247ee27d05f580de1d74","type":"INDEX","name":"IDX_MEDDRA_PT_GENDER_SPECIFIC_PT_CODE_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_PT_GENDER_SPECIFIC_PT_CODE_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_PT_GENDER_SPECIFIC</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PT_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}