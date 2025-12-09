create index halodb.idx_mp_pp_phpid_source_key on
    halodb.mpd_mp_pp_phpid (
        sender_local_code
    );


-- sqlcl_snapshot {"hash":"4eef7a011f88f729ff9c49a0066074cd3c79eae1","type":"INDEX","name":"IDX_MP_PP_PHPID_SOURCE_KEY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MP_PP_PHPID_SOURCE_KEY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP_PHPID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SENDER_LOCAL_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}