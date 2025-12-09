create index halodb.idx_mpd_msg_res_halo_code_out on
    halodb.mpd_message_result (
        halo_code_out
    );


-- sqlcl_snapshot {"hash":"855c6c3c7cd016a471e49599770f78f9d732cef3","type":"INDEX","name":"IDX_MPD_MSG_RES_HALO_CODE_OUT","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MSG_RES_HALO_CODE_OUT</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MESSAGE_RESULT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE_OUT</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}