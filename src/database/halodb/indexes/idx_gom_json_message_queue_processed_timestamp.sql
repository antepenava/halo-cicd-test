create index halodb.idx_gom_json_message_queue_processed_timestamp on
    halodb.gom_json_message_queue (
        processed_timestamp
    );


-- sqlcl_snapshot {"hash":"030d54329d69fcc3f677b190778ec6098cb8950f","type":"INDEX","name":"IDX_GOM_JSON_MESSAGE_QUEUE_PROCESSED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_JSON_MESSAGE_QUEUE_PROCESSED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_JSON_MESSAGE_QUEUE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PROCESSED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}