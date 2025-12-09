create unique index halodb.ak_mpd_device_master_rev on
    halodb.mpd_device (
        master_id,
        revision,
        entity_id
    );


-- sqlcl_snapshot {"hash":"54e357926301d46130c95d6af05b82f08025924a","type":"INDEX","name":"AK_MPD_DEVICE_MASTER_REV","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>AK_MPD_DEVICE_MASTER_REV</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_DEVICE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}