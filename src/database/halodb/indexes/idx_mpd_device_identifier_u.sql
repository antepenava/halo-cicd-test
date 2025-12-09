create index halodb.idx_mpd_device_identifier_u on
    halodb.mpd_device ( upper(device_identifier) );


-- sqlcl_snapshot {"hash":"abdf5ba033d894b1d4713af5564824db0573b47b","type":"INDEX","name":"IDX_MPD_DEVICE_IDENTIFIER_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_DEVICE_IDENTIFIER_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_DEVICE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"DEVICE_IDENTIFIER\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}