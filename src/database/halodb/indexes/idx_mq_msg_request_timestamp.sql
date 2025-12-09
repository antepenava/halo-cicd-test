create index halodb.idx_mq_msg_request_timestamp on
    halodb.mq_message (
        request_timestamp
    );


-- sqlcl_snapshot {"hash":"61af4248f25bddf93f3a8f40994f606848f9ffcb","type":"INDEX","name":"IDX_MQ_MSG_REQUEST_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MQ_MSG_REQUEST_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MQ_MESSAGE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>REQUEST_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}