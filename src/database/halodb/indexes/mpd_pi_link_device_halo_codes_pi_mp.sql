create index halodb.mpd_pi_link_device_halo_codes_pi_mp on
    halodb.mpd_pi_link_device (
        halo_code_pi,
        halo_code_device
    );


-- sqlcl_snapshot {"hash":"6ca508b19cebe87d992b9aacbfcdce601b55c43e","type":"INDEX","name":"MPD_PI_LINK_DEVICE_HALO_CODES_PI_MP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>MPD_PI_LINK_DEVICE_HALO_CODES_PI_MP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI_LINK_DEVICE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE_PI</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE_DEVICE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}