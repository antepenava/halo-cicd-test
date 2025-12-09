create index halodb.idx_mir_clinical_event_info_code_choice_delete_log_deleted_rowid on
    halodb.mir_clinical_event_info_code_choice_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"06866138fb841dc4a5297032ac1f128322f418e5","type":"INDEX","name":"IDX_MIR_CLINICAL_EVENT_INFO_CODE_CHOICE_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_CLINICAL_EVENT_INFO_CODE_CHOICE_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_CLINICAL_EVENT_INFO_CODE_CHOICE_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}