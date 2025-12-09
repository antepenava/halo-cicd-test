create index halodb.idx_mpd_device_batch_mpd_device_fk on
    halodb.mpd_device_batch (
        mpd_device_id
    );


-- sqlcl_snapshot {"hash":"39a76c32ca4adb10b269ce4b791b8bdfec9e9396","type":"INDEX","name":"IDX_MPD_DEVICE_BATCH_MPD_DEVICE_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_DEVICE_BATCH_MPD_DEVICE_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_DEVICE_BATCH</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_DEVICE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}