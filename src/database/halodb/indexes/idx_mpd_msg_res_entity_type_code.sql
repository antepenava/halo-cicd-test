create index halodb.idx_mpd_msg_res_entity_type_code on
    halodb.mpd_message_result (
        entity_type_code
    );


-- sqlcl_snapshot {"hash":"529580a892f5692ee655a4b6d6c5f62b11b6c452","type":"INDEX","name":"IDX_MPD_MSG_RES_ENTITY_TYPE_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MSG_RES_ENTITY_TYPE_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MESSAGE_RESULT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_TYPE_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}