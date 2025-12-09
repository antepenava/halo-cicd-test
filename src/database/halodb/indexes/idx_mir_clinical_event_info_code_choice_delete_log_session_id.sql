create index halodb.idx_mir_clinical_event_info_code_choice_delete_log_session_id on
    halodb.mir_clinical_event_info_code_choice_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"16afe539d6f7344d06cb1bc6a8735ab388674041","type":"INDEX","name":"IDX_MIR_CLINICAL_EVENT_INFO_CODE_CHOICE_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_CLINICAL_EVENT_INFO_CODE_CHOICE_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_CLINICAL_EVENT_INFO_CODE_CHOICE_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}