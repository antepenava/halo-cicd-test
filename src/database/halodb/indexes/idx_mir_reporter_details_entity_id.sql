create index halodb.idx_mir_reporter_details_entity_id on
    halodb.mir_reporter_details (
        entity_id
    );


-- sqlcl_snapshot {"hash":"f0a0b775643fcfa79f69da6d2e0cd541b9227936","type":"INDEX","name":"IDX_MIR_REPORTER_DETAILS_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_REPORTER_DETAILS_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_REPORTER_DETAILS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}