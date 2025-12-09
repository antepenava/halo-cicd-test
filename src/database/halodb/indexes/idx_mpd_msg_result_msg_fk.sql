create index halodb.idx_mpd_msg_result_msg_fk on
    halodb.mpd_message_result (
        mpd_message_id
    );


-- sqlcl_snapshot {"hash":"5feb16fb0ae15165cb21f041935e4b364a9b89a3","type":"INDEX","name":"IDX_MPD_MSG_RESULT_MSG_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MSG_RESULT_MSG_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MESSAGE_RESULT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_MESSAGE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}