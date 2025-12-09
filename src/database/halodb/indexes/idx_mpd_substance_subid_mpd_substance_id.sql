create index halodb.idx_mpd_substance_subid_mpd_substance_id on
    halodb.mpd_substance_subid (
        mpd_substance_id
    );


-- sqlcl_snapshot {"hash":"e2ae8abfdd156c162affb82a6ba4f4b4b66039c5","type":"INDEX","name":"IDX_MPD_SUBSTANCE_SUBID_MPD_SUBSTANCE_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_SUBID_MPD_SUBSTANCE_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_SUBID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_SUBSTANCE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}