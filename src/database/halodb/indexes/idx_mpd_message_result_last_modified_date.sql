create index halodb.idx_mpd_message_result_last_modified_date on
    halodb.mpd_message_result (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"7a83463fb6cf89e55abbbf71e4a2d87fe7ac849a","type":"INDEX","name":"IDX_MPD_MESSAGE_RESULT_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MESSAGE_RESULT_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MESSAGE_RESULT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}