create index halodb.idx_mq_msg_sender on
    halodb.mq_message (
        sender
    );


-- sqlcl_snapshot {"hash":"24436b4dd5d1633cb2cb393ede9e5135db3475cb","type":"INDEX","name":"IDX_MQ_MSG_SENDER","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MQ_MSG_SENDER</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MQ_MESSAGE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SENDER</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}