create index halodb.idx_mpd_mp_atc_mpd_mp_id on
    halodb.mpd_mp_atc (
        mpd_mp_id
    );


-- sqlcl_snapshot {"hash":"07570fcd8cd24c89b36b36597be3199624c49b59","type":"INDEX","name":"IDX_MPD_MP_ATC_MPD_MP_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_ATC_MPD_MP_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_ATC</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_MP_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}