create index halodb.idx_mpd_msg_res_operation_type on
    halodb.mpd_message_result (
        operation_type
    );


-- sqlcl_snapshot {"hash":"adc24789cff34a84762911c71e800eaa1e1faa8f","type":"INDEX","name":"IDX_MPD_MSG_RES_OPERATION_TYPE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MSG_RES_OPERATION_TYPE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MESSAGE_RESULT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>OPERATION_TYPE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}