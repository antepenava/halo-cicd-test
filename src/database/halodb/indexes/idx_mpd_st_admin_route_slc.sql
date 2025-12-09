create index halodb.idx_mpd_st_admin_route_slc on
    halodb.mpd_st_admin_route (
        sender_local_code
    );


-- sqlcl_snapshot {"hash":"b91f481c3037230341f7c805f622ef3c52c246d9","type":"INDEX","name":"IDX_MPD_ST_ADMIN_ROUTE_SLC","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_ST_ADMIN_ROUTE_SLC</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_ST_ADMIN_ROUTE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SENDER_LOCAL_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}