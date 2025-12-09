create index halodb.idx_mpd_st_admin_route_halo_code on
    halodb.mpd_st_admin_route (
        halo_code
    );


-- sqlcl_snapshot {"hash":"aeab42c98986eff16f751bdb1657bb58cfdd5f91","type":"INDEX","name":"IDX_MPD_ST_ADMIN_ROUTE_HALO_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_ST_ADMIN_ROUTE_HALO_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_ST_ADMIN_ROUTE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}