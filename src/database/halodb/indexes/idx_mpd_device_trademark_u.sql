create index halodb.idx_mpd_device_trademark_u on
    halodb.mpd_device ( upper(trademark_name) );


-- sqlcl_snapshot {"hash":"7be89280fd3e5c492731520b2dfb86b3eae8fb8a","type":"INDEX","name":"IDX_MPD_DEVICE_TRADEMARK_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_DEVICE_TRADEMARK_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_DEVICE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"TRADEMARK_NAME\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}