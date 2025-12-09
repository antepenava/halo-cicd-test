create index halodb.idx_mpd_device_batch_entity_id on
    halodb.mpd_device_batch (
        entity_id
    );


-- sqlcl_snapshot {"hash":"960b50182123af08c33dcc2ff80dae8583a0a76b","type":"INDEX","name":"IDX_MPD_DEVICE_BATCH_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_DEVICE_BATCH_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_DEVICE_BATCH</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}