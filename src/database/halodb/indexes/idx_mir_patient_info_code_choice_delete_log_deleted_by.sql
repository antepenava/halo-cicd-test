create index halodb.idx_mir_patient_info_code_choice_delete_log_deleted_by on
    halodb.mir_patient_info_code_choice_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"01ffa408d8065a04ecfe21053c1f8e678ca218a8","type":"INDEX","name":"IDX_MIR_PATIENT_INFO_CODE_CHOICE_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_PATIENT_INFO_CODE_CHOICE_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_PATIENT_INFO_CODE_CHOICE_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}