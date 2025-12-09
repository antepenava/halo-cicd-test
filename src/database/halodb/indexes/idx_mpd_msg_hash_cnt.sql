create index halodb.idx_mpd_msg_hash_cnt on
    halodb.mpd_message (
        hash_md5,
        content_length
    );


-- sqlcl_snapshot {"hash":"b2786091926cee5600ab74a9b4d0acc0b48962f8","type":"INDEX","name":"IDX_MPD_MSG_HASH_CNT","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MSG_HASH_CNT</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MESSAGE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HASH_MD5</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>CONTENT_LENGTH</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}