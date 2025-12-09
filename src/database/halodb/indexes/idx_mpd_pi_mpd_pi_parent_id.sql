create index halodb.idx_mpd_pi_mpd_pi_parent_id on
    halodb.mpd_pi (
        mpd_pi_parent_id
    );


-- sqlcl_snapshot {"hash":"e08d8e07c6020ab40716b67f998d0d323ab12d04","type":"INDEX","name":"IDX_MPD_PI_MPD_PI_PARENT_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_MPD_PI_PARENT_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_PI_PARENT_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}