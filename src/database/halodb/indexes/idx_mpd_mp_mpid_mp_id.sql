create index halodb.idx_mpd_mp_mpid_mp_id on
    halodb.mpd_mp_mpid (
        mpd_mp_id
    );


-- sqlcl_snapshot {"hash":"6507fcea6a54c19ea095efe60d250529fdfdd78f","type":"INDEX","name":"IDX_MPD_MP_MPID_MP_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_MPID_MP_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_MPID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_MP_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}