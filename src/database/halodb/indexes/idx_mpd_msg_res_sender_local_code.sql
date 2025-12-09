create index halodb.idx_mpd_msg_res_sender_local_code on
    halodb.mpd_message_result (
        sender_local_code
    );


-- sqlcl_snapshot {"hash":"ba1aa70bcc3d9cd859260a5711378202d01939c6","type":"INDEX","name":"IDX_MPD_MSG_RES_SENDER_LOCAL_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MSG_RES_SENDER_LOCAL_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MESSAGE_RESULT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SENDER_LOCAL_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}