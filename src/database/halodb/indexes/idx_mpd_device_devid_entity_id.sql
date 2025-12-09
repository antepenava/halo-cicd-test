create index halodb.idx_mpd_device_devid_entity_id on
    halodb.mpd_device_devid (
        entity_id
    );


-- sqlcl_snapshot {"hash":"74a1e89bab8298b5d003d7db59fb0b899ad4ba4d","type":"INDEX","name":"IDX_MPD_DEVICE_DEVID_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_DEVICE_DEVID_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_DEVICE_DEVID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}