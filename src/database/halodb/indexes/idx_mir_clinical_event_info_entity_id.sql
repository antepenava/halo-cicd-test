create index halodb.idx_mir_clinical_event_info_entity_id on
    halodb.mir_clinical_event_info (
        entity_id
    );


-- sqlcl_snapshot {"hash":"fcea4abef799d4e3e8c55727dd7e81588a3527be","type":"INDEX","name":"IDX_MIR_CLINICAL_EVENT_INFO_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_CLINICAL_EVENT_INFO_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_CLINICAL_EVENT_INFO</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}