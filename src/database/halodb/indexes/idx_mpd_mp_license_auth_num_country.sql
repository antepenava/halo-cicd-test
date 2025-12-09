create index halodb.idx_mpd_mp_license_auth_num_country on
    halodb.mpd_mp_license (
        auth_num,
        auth_country_code
    );


-- sqlcl_snapshot {"hash":"39a6c057e7daffd45001da8fcab00f1a7676694b","type":"INDEX","name":"IDX_MPD_MP_LICENSE_AUTH_NUM_COUNTRY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_LICENSE_AUTH_NUM_COUNTRY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_LICENSE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>AUTH_NUM</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>AUTH_COUNTRY_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}