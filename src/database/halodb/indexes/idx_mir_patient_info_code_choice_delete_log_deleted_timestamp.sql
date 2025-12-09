create index halodb.idx_mir_patient_info_code_choice_delete_log_deleted_timestamp on
    halodb.mir_patient_info_code_choice_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"d0a497bf5adab5c00e2671af4fe8d15137006f51","type":"INDEX","name":"IDX_MIR_PATIENT_INFO_CODE_CHOICE_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_PATIENT_INFO_CODE_CHOICE_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_PATIENT_INFO_CODE_CHOICE_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}