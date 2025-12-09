create index halodb.idx_mpd_st_admin_route_entity_id on
    halodb.mpd_st_admin_route (
        entity_id
    );


-- sqlcl_snapshot {"hash":"b32115e28bd79ecf3c36900e27b1e5693c262dbe","type":"INDEX","name":"IDX_MPD_ST_ADMIN_ROUTE_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_ST_ADMIN_ROUTE_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_ST_ADMIN_ROUTE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}