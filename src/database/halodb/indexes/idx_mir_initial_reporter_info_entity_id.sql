create index halodb.idx_mir_initial_reporter_info_entity_id on
    halodb.mir_initial_reporter_info (
        entity_id
    );


-- sqlcl_snapshot {"hash":"89231e2372ae8c924cfef946fbcd45b4e4a4f6c0","type":"INDEX","name":"IDX_MIR_INITIAL_REPORTER_INFO_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_INITIAL_REPORTER_INFO_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_INITIAL_REPORTER_INFO</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}