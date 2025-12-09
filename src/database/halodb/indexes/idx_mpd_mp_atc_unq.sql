create unique index halodb.idx_mpd_mp_atc_unq on
    halodb.mpd_mp_atc (
        mpd_mp_id,
        atc_code
    );


-- sqlcl_snapshot {"hash":"3340923da1bc7c9519723a1421e19b9a75e07d03","type":"INDEX","name":"IDX_MPD_MP_ATC_UNQ","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_ATC_UNQ</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_ATC</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_MP_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ATC_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}