create index halodb.idx_gom_json_message_queue_session_id on
    halodb.gom_json_message_queue (
        session_id
    );


-- sqlcl_snapshot {"hash":"b57085af73877770629d3c5de7e878ca329fb750","type":"INDEX","name":"IDX_GOM_JSON_MESSAGE_QUEUE_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_JSON_MESSAGE_QUEUE_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_JSON_MESSAGE_QUEUE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}