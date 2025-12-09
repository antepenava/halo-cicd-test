create index halodb.idx_mp_name_source on
    halodb.mpd_mp_name (
        mpd_st_source_id
    );


-- sqlcl_snapshot {"hash":"f2f6ec02af93a15650b2ad4114d7ba172d9d8223","type":"INDEX","name":"IDX_MP_NAME_SOURCE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MP_NAME_SOURCE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_NAME</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_ST_SOURCE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}