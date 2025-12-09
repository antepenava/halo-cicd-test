create index halodb.idx_mpd_mp_license_source_id on
    halodb.mpd_mp_license (
        mpd_st_source_id
    );


-- sqlcl_snapshot {"hash":"baa19747208f513f9da793f22232956716c919b6","type":"INDEX","name":"IDX_MPD_MP_LICENSE_SOURCE_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_LICENSE_SOURCE_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_LICENSE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_ST_SOURCE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}