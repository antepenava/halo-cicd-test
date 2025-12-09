create index halodb.idx_mpd_device_devid_dev_nom_cs on
    halodb.mpd_device_devid (
        mpd_device_id,
        device_nomenclature_code_system
    );


-- sqlcl_snapshot {"hash":"7c25b61563482e077bb2673c0752f35cc5e30c19","type":"INDEX","name":"IDX_MPD_DEVICE_DEVID_DEV_NOM_CS","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_DEVICE_DEVID_DEV_NOM_CS</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_DEVICE_DEVID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_DEVICE_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>DEVICE_NOMENCLATURE_CODE_SYSTEM</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}