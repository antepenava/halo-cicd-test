create unique index halodb.pk_mpd_substance_subid on
    halodb.mpd_substance_subid (
        mpd_substance_subid_id
    );


-- sqlcl_snapshot {"hash":"8fae0892cc4684582b6e8b11b1678435f3ee5c2d","type":"INDEX","name":"PK_MPD_SUBSTANCE_SUBID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>PK_MPD_SUBSTANCE_SUBID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_SUBID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_SUBSTANCE_SUBID_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}