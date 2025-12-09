create index halodb.idx_mpd_mp_name_mpd_mp_id on
    halodb.mpd_mp_name (
        mpd_mp_id
    );


-- sqlcl_snapshot {"hash":"dced0f2a94aa95f0588bde5ffc76111ac86dca1b","type":"INDEX","name":"IDX_MPD_MP_NAME_MPD_MP_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_NAME_MPD_MP_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_NAME</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_MP_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}