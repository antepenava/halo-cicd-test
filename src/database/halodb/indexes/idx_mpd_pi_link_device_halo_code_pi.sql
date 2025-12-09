create index halodb.idx_mpd_pi_link_device_halo_code_pi on
    halodb.mpd_pi_link_device (
        halo_code_pi
    );


-- sqlcl_snapshot {"hash":"bf88e63742f628619048e147cb49cdf23a7592b4","type":"INDEX","name":"IDX_MPD_PI_LINK_DEVICE_HALO_CODE_PI","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_LINK_DEVICE_HALO_CODE_PI</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI_LINK_DEVICE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE_PI</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}