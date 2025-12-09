create index halodb.idx_mpd_pi_misspelling_name on
    halodb.mpd_pi_misspelling (
        misspelling_name
    );


-- sqlcl_snapshot {"hash":"a13f6343ec967de429aa81a72cccebc6e3117977","type":"INDEX","name":"IDX_MPD_PI_MISSPELLING_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_MISSPELLING_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI_MISSPELLING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MISSPELLING_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}