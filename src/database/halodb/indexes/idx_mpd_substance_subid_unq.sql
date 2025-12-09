create unique index halodb.idx_mpd_substance_subid_unq on
    halodb.mpd_substance_subid (
        mpd_substance_id,
        public_subid,
        mpd_st_source_id
    );


-- sqlcl_snapshot {"hash":"8bd56f4a0fd58e5d96b3e7e492a6ee230d680e9d","type":"INDEX","name":"IDX_MPD_SUBSTANCE_SUBID_UNQ","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_SUBID_UNQ</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_SUBID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_SUBSTANCE_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>PUBLIC_SUBID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MPD_ST_SOURCE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}