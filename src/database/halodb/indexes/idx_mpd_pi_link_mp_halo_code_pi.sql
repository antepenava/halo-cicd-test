create index halodb.idx_mpd_pi_link_mp_halo_code_pi on
    halodb.mpd_pi_link_mp (
        halo_code_pi
    );


-- sqlcl_snapshot {"hash":"54044b0013dde1daf1631105850c236414dd10e6","type":"INDEX","name":"IDX_MPD_PI_LINK_MP_HALO_CODE_PI","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_LINK_MP_HALO_CODE_PI</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI_LINK_MP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE_PI</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}