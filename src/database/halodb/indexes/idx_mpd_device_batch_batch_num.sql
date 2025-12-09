create index halodb.idx_mpd_device_batch_batch_num on
    halodb.mpd_device_batch (
        batch_num
    );


-- sqlcl_snapshot {"hash":"cdee27e1febfd508d722e485ae0659ba5b398ebd","type":"INDEX","name":"IDX_MPD_DEVICE_BATCH_BATCH_NUM","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_DEVICE_BATCH_BATCH_NUM</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_DEVICE_BATCH</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>BATCH_NUM</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}