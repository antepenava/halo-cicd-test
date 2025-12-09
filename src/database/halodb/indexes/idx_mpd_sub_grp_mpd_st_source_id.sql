create index halodb.idx_mpd_sub_grp_mpd_st_source_id on
    halodb.mpd_substance_group (
        mpd_st_source_id
    );


-- sqlcl_snapshot {"hash":"09c1ab7813eaf4fac7420f1acbc0c537390208d6","type":"INDEX","name":"IDX_MPD_SUB_GRP_MPD_ST_SOURCE_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUB_GRP_MPD_ST_SOURCE_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_GROUP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_ST_SOURCE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}