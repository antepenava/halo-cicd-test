create index halodb.idx_mpd_device_devid_dev_nom_value on
    halodb.mpd_device_devid (
        mpd_device_id,
        device_nomenclature_value
    );


-- sqlcl_snapshot {"hash":"1a1fb51fc667b86dc49162f85c345149ffdb7d1d","type":"INDEX","name":"IDX_MPD_DEVICE_DEVID_DEV_NOM_VALUE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_DEVICE_DEVID_DEV_NOM_VALUE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_DEVICE_DEVID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_DEVICE_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>DEVICE_NOMENCLATURE_VALUE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}