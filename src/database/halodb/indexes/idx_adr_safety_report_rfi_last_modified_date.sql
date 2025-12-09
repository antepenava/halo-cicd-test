create index halodb.idx_adr_safety_report_rfi_last_modified_date on
    halodb.adr_safety_report_rfi (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"a8f38db8a0a69221f62006c66459a17d3502d700","type":"INDEX","name":"IDX_ADR_SAFETY_REPORT_RFI_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ADR_SAFETY_REPORT_RFI_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>ADR_SAFETY_REPORT_RFI</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}