create index halodb.idx_mir_contact_info_reporter_delete_log_entity_id on
    halodb.mir_contact_info_reporter_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"85e8bb6f5c545da980601499a62e5fef6043e4e4","type":"INDEX","name":"IDX_MIR_CONTACT_INFO_REPORTER_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_CONTACT_INFO_REPORTER_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_CONTACT_INFO_REPORTER_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}