create index halodb.mpd_pi_link_mp_halo_codes_pi_mp on
    halodb.mpd_pi_link_mp (
        halo_code_pi,
        halo_code_mp
    );


-- sqlcl_snapshot {"hash":"285408fd0cab60c423d99ef3443dc9e091282d84","type":"INDEX","name":"MPD_PI_LINK_MP_HALO_CODES_PI_MP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>MPD_PI_LINK_MP_HALO_CODES_PI_MP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI_LINK_MP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE_PI</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE_MP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}