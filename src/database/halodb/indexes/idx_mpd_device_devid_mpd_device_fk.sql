create index halodb.idx_mpd_device_devid_mpd_device_fk on
    halodb.mpd_device_devid (
        mpd_device_id
    );


-- sqlcl_snapshot {"hash":"0f7395bc7bd4c1c67fb8ada785391a463940aa00","type":"INDEX","name":"IDX_MPD_DEVICE_DEVID_MPD_DEVICE_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_DEVICE_DEVID_MPD_DEVICE_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_DEVICE_DEVID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_DEVICE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}