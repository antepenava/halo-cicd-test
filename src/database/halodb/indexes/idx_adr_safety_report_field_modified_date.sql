create index halodb.idx_adr_safety_report_field_modified_date on
    halodb.adr_safety_report_field (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"1f6ecce53b84a0ed7f9db5c2d36600fc9f6a15a3","type":"INDEX","name":"IDX_ADR_SAFETY_REPORT_FIELD_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ADR_SAFETY_REPORT_FIELD_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>ADR_SAFETY_REPORT_FIELD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}