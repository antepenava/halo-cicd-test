create index halodb.idx_map_reported_device_mpd_pi_id on
    halodb.map_reported_device (
        mpd_pi_id
    );


-- sqlcl_snapshot {"hash":"4cd9d0cb3e85f01622268119b7b305edaba04282","type":"INDEX","name":"IDX_MAP_REPORTED_DEVICE_MPD_PI_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MAP_REPORTED_DEVICE_MPD_PI_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MAP_REPORTED_DEVICE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_PI_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}