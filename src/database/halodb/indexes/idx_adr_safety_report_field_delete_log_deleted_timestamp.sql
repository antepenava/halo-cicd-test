create index halodb.idx_adr_safety_report_field_delete_log_deleted_timestamp on
    halodb.adr_safety_report_field_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"1581f2e577c4129116082c69b193b4dcb2a1760c","type":"INDEX","name":"IDX_ADR_SAFETY_REPORT_FIELD_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ADR_SAFETY_REPORT_FIELD_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>ADR_SAFETY_REPORT_FIELD_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}