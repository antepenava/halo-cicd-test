create index halodb.idx_mpd_mp_mpid_slc on
    halodb.mpd_mp_mpid (
        sender_local_code
    );


-- sqlcl_snapshot {"hash":"89a7c4a0dc3ad1d56937bb4c15dd6feb8215c4d3","type":"INDEX","name":"IDX_MPD_MP_MPID_SLC","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_MPID_SLC</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_MPID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SENDER_LOCAL_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}