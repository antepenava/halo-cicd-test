create index halodb.idx_gom_json_message_queue_created_timestamp on
    halodb.gom_json_message_queue (
        created_timestamp
    );


-- sqlcl_snapshot {"hash":"572e116d10bf3574d3913e595e16bfc392a5617c","type":"INDEX","name":"IDX_GOM_JSON_MESSAGE_QUEUE_CREATED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_JSON_MESSAGE_QUEUE_CREATED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_JSON_MESSAGE_QUEUE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>CREATED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}