create index halodb.idx_mpd_st_admin_route_name on
    halodb.mpd_st_admin_route (
        admin_route_name
    );


-- sqlcl_snapshot {"hash":"943b3b9f4f75d38a5f68f564b7ed68cc9e1b4288","type":"INDEX","name":"IDX_MPD_ST_ADMIN_ROUTE_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_ST_ADMIN_ROUTE_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_ST_ADMIN_ROUTE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ADMIN_ROUTE_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}