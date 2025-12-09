create index halodb.idx_mpd_substance_subid_source_key on
    halodb.mpd_substance_subid (
        mpd_st_source_id,
        sender_local_code
    );


-- sqlcl_snapshot {"hash":"2fa7c818fa2d9ecdc3ea2ca151cef9f8f82ea21d","type":"INDEX","name":"IDX_MPD_SUBSTANCE_SUBID_SOURCE_KEY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_SUBID_SOURCE_KEY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_SUBID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_ST_SOURCE_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SENDER_LOCAL_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}