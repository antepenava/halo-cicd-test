create index halodb.idx_mpd_substance_subid_public_subid_upp on
    halodb.mpd_substance_subid ( upper(public_subid) );


-- sqlcl_snapshot {"hash":"21b695baa5289d10d168be6afe6af4562dd2d5d3","type":"INDEX","name":"IDX_MPD_SUBSTANCE_SUBID_PUBLIC_SUBID_UPP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_SUBID_PUBLIC_SUBID_UPP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_SUBID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"PUBLIC_SUBID\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}