create index halodb.idx_adr_safety_report_rfi_field_delete_log_deleted_rowid on
    halodb.adr_safety_report_rfi_field_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"4be694bc7f0ecbf6bc479684c563b0881d9f0057","type":"INDEX","name":"IDX_ADR_SAFETY_REPORT_RFI_FIELD_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ADR_SAFETY_REPORT_RFI_FIELD_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>ADR_SAFETY_REPORT_RFI_FIELD_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}