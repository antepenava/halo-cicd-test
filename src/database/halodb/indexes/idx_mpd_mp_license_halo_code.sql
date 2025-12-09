create index halodb.idx_mpd_mp_license_halo_code on
    halodb.mpd_mp_license (
        halo_code
    );


-- sqlcl_snapshot {"hash":"6a41205485e0a79bbdb0d35b92eefefff530bfb7","type":"INDEX","name":"IDX_MPD_MP_LICENSE_HALO_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_LICENSE_HALO_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_LICENSE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}