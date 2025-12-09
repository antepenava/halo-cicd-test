create index halodb.idx_mpd_pi_link_device_mpd_mp_id on
    halodb.mpd_pi_link_device (
        mpd_device_id
    );


-- sqlcl_snapshot {"hash":"254581f347dd654eaef4527282129b5f5943423c","type":"INDEX","name":"IDX_MPD_PI_LINK_DEVICE_MPD_MP_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_LINK_DEVICE_MPD_MP_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI_LINK_DEVICE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_DEVICE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}