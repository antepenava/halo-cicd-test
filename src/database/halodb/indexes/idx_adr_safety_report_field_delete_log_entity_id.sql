create index halodb.idx_adr_safety_report_field_delete_log_entity_id on
    halodb.adr_safety_report_field_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"e098eb1ef9b6d203392f013e7ab4a4c77a1a43fa","type":"INDEX","name":"IDX_ADR_SAFETY_REPORT_FIELD_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ADR_SAFETY_REPORT_FIELD_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>ADR_SAFETY_REPORT_FIELD_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}