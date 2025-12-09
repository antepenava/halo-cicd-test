create index halodb.idx_mpd_mp_mpid_mpid on
    halodb.mpd_mp_mpid (
        public_mpid
    );


-- sqlcl_snapshot {"hash":"883e38535f79c7480f30b330669076d716f0cde9","type":"INDEX","name":"IDX_MPD_MP_MPID_MPID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_MPID_MPID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_MPID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PUBLIC_MPID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}