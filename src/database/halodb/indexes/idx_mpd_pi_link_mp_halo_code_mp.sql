create index halodb.idx_mpd_pi_link_mp_halo_code_mp on
    halodb.mpd_pi_link_mp (
        halo_code_mp
    );


-- sqlcl_snapshot {"hash":"2bf267d70cb19bc1321d0d6f7f55cb97d36f0b55","type":"INDEX","name":"IDX_MPD_PI_LINK_MP_HALO_CODE_MP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_LINK_MP_HALO_CODE_MP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI_LINK_MP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE_MP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}