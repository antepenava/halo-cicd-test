create index halodb.idx_gom_e2br3_argus_icsr_message_queue_entity_id on
    halodb.gom_e2br3_argus_icsr_message_queue (
        entity_id
    );


-- sqlcl_snapshot {"hash":"857d8dfb6fbcf7696b78a1b675ab21e7a50ddac0","type":"INDEX","name":"IDX_GOM_E2BR3_ARGUS_ICSR_MESSAGE_QUEUE_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_E2BR3_ARGUS_ICSR_MESSAGE_QUEUE_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_ARGUS_ICSR_MESSAGE_QUEUE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}