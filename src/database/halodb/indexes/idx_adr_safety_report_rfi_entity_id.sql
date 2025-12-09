create index halodb.idx_adr_safety_report_rfi_entity_id on
    halodb.adr_safety_report_rfi (
        entity_id
    );


-- sqlcl_snapshot {"hash":"d2450c5f9402fbe5f83155d1989e04545cb71724","type":"INDEX","name":"IDX_ADR_SAFETY_REPORT_RFI_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ADR_SAFETY_REPORT_RFI_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>ADR_SAFETY_REPORT_RFI</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}