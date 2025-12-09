create index halodb.idx_adr_safety_report_rfi_field_entity_id on
    halodb.adr_safety_report_rfi_field (
        entity_id
    );


-- sqlcl_snapshot {"hash":"362eddc0040b234cbae2ec58ccd77381e5f357fa","type":"INDEX","name":"IDX_ADR_SAFETY_REPORT_RFI_FIELD_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ADR_SAFETY_REPORT_RFI_FIELD_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>ADR_SAFETY_REPORT_RFI_FIELD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}