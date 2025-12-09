create index halodb.idx_mpd_device_devid_value on
    halodb.mpd_device_devid (
        device_nomenclature_value
    );


-- sqlcl_snapshot {"hash":"3a9fb8f314a18efa6af6fd34f0db9467ad000f78","type":"INDEX","name":"IDX_MPD_DEVICE_DEVID_VALUE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_DEVICE_DEVID_VALUE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_DEVICE_DEVID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DEVICE_NOMENCLATURE_VALUE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}