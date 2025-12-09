create index halodb.idx_mpd_substance_subid_mpd_st_source_id on
    halodb.mpd_substance_subid (
        mpd_st_source_id
    );


-- sqlcl_snapshot {"hash":"6d2eed2ca2389573629d78a1a4bed8e8d5d545fc","type":"INDEX","name":"IDX_MPD_SUBSTANCE_SUBID_MPD_ST_SOURCE_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_SUBID_MPD_ST_SOURCE_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_SUBID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_ST_SOURCE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}