create index halodb.idx_mir_patient_info_code_choice_patient_info_fk on
    halodb.mir_patient_info_code_choice (
        mir_patient_info_id
    );


-- sqlcl_snapshot {"hash":"a3f591544bb0a25a68650bd607c5dea81f819e0d","type":"INDEX","name":"IDX_MIR_PATIENT_INFO_CODE_CHOICE_PATIENT_INFO_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_PATIENT_INFO_CODE_CHOICE_PATIENT_INFO_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_PATIENT_INFO_CODE_CHOICE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_PATIENT_INFO_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}