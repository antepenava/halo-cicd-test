create index halodb.idx_mpd_substance_subid_public_subid on
    halodb.mpd_substance_subid (
        public_subid
    );


-- sqlcl_snapshot {"hash":"c80eea54a963e819b8d0ae785811c44e58648864","type":"INDEX","name":"IDX_MPD_SUBSTANCE_SUBID_PUBLIC_SUBID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_SUBID_PUBLIC_SUBID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_SUBID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PUBLIC_SUBID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}