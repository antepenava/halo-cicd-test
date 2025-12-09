create unique index halodb.adr_safety_report_field_unq on
    halodb.adr_safety_report_field (
        adr_safety_report_id,
        field_name,
        entity_id
    );


-- sqlcl_snapshot {"hash":"1f20edffa4630f78264ffe40c903c27c5c183556","type":"INDEX","name":"ADR_SAFETY_REPORT_FIELD_UNQ","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>ADR_SAFETY_REPORT_FIELD_UNQ</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>ADR_SAFETY_REPORT_FIELD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ADR_SAFETY_REPORT_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>FIELD_NAME</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}