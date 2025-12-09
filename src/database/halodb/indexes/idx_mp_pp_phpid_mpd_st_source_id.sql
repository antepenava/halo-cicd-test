create index halodb.idx_mp_pp_phpid_mpd_st_source_id on
    halodb.mpd_mp_pp_phpid (
        mpd_st_source_id
    );


-- sqlcl_snapshot {"hash":"dba0e2d3ee46f7f8d083ca448b250191a234f2e1","type":"INDEX","name":"IDX_MP_PP_PHPID_MPD_ST_SOURCE_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MP_PP_PHPID_MPD_ST_SOURCE_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP_PHPID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_ST_SOURCE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}