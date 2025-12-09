create index halodb.idx_mpd_device_trademark on
    halodb.mpd_device (
        trademark_name
    );


-- sqlcl_snapshot {"hash":"6fbb5ea0af5e7a215a450af538b09a7cbf79834f","type":"INDEX","name":"IDX_MPD_DEVICE_TRADEMARK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_DEVICE_TRADEMARK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_DEVICE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>TRADEMARK_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}