create index halodb.idx_mpd_pi_link_device_halo_code_mp on
    halodb.mpd_pi_link_device (
        halo_code_device
    );


-- sqlcl_snapshot {"hash":"b0dc8cfa5d6ad40b313d62f75aec0b7ea6702686","type":"INDEX","name":"IDX_MPD_PI_LINK_DEVICE_HALO_CODE_MP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_LINK_DEVICE_HALO_CODE_MP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI_LINK_DEVICE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE_DEVICE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}