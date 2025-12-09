create index halodb.idx_mpd_msg_res_halo_code_in on
    halodb.mpd_message_result (
        halo_code_in
    );


-- sqlcl_snapshot {"hash":"7fbfd84ef53611e95f334c096aab59081c5cc9d9","type":"INDEX","name":"IDX_MPD_MSG_RES_HALO_CODE_IN","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MSG_RES_HALO_CODE_IN</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MESSAGE_RESULT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE_IN</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}