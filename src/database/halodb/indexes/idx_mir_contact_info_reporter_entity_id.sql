create index halodb.idx_mir_contact_info_reporter_entity_id on
    halodb.mir_contact_info_reporter (
        entity_id
    );


-- sqlcl_snapshot {"hash":"326cd58633a847fe10e429e0d863f4eb57da0d53","type":"INDEX","name":"IDX_MIR_CONTACT_INFO_REPORTER_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_CONTACT_INFO_REPORTER_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_CONTACT_INFO_REPORTER</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}