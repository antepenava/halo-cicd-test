create index halodb.idx_mpd_msg_res_result_text on
    halodb.mpd_message_result (
        result_text
    );


-- sqlcl_snapshot {"hash":"3c5b7376b591015593a4286aec8727587ceb792a","type":"INDEX","name":"IDX_MPD_MSG_RES_RESULT_TEXT","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MSG_RES_RESULT_TEXT</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MESSAGE_RESULT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>RESULT_TEXT</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}