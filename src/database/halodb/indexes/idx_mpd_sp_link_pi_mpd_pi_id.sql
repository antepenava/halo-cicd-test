create index halodb.idx_mpd_sp_link_pi_mpd_pi_id on
    halodb.mpd_sp_link_pi (
        mpd_pi_id
    );


-- sqlcl_snapshot {"hash":"8f39fc13b34779844890ce37f8bbeaa96df511bc","type":"INDEX","name":"IDX_MPD_SP_LINK_PI_MPD_PI_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_LINK_PI_MPD_PI_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP_LINK_PI</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_PI_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}