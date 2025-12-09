create index halodb.idx_mir_patient_info_code_choice_delete_log_entity_id on
    halodb.mir_patient_info_code_choice_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"70df2845f66e586d4e4f116eb5372c1a3e608211","type":"INDEX","name":"IDX_MIR_PATIENT_INFO_CODE_CHOICE_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_PATIENT_INFO_CODE_CHOICE_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_PATIENT_INFO_CODE_CHOICE_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}