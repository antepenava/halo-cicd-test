create index halodb.idx_mpd_pi_link_device_mpd_pi_id on
    halodb.mpd_pi_link_device (
        mpd_pi_id
    );


-- sqlcl_snapshot {"hash":"e0fffe0ba63fc7a1fff35083d1db0b03ced20907","type":"INDEX","name":"IDX_MPD_PI_LINK_DEVICE_MPD_PI_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_LINK_DEVICE_MPD_PI_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI_LINK_DEVICE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_PI_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}