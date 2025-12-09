create unique index halodb.pk_mpd_mp_pp_phpid on
    halodb.mpd_mp_pp_phpid (
        mpd_mp_pp_phpid_id
    );


-- sqlcl_snapshot {"hash":"a29d3845519406b903a9f08b93d22db37b7d4d3d","type":"INDEX","name":"PK_MPD_MP_PP_PHPID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>PK_MPD_MP_PP_PHPID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP_PHPID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_MP_PP_PHPID_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}