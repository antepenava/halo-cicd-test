create index halodb.idx_mpd_mp_mpid_source_id on
    halodb.mpd_mp_mpid (
        mpd_st_source_id
    );


-- sqlcl_snapshot {"hash":"5cd5cc03d68d2e60b205562747e7cfd5b6344a65","type":"INDEX","name":"IDX_MPD_MP_MPID_SOURCE_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_MPID_SOURCE_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_MPID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_ST_SOURCE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}