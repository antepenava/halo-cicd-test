create index halodb.idx_mpd_pi_mp_pp_id on
    halodb.mpd_pi (
        mpd_mp_pp_id
    );


-- sqlcl_snapshot {"hash":"10db318aacb6c894624d5db2da8fa1d54aaf2af1","type":"INDEX","name":"IDX_MPD_PI_MP_PP_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_MP_PP_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_MP_PP_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}