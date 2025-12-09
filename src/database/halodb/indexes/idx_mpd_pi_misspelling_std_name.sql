create index halodb.idx_mpd_pi_misspelling_std_name on
    halodb.mpd_pi_misspelling (
        standard_name
    );


-- sqlcl_snapshot {"hash":"59f15056f13c838e67185504a752927fa3275c3f","type":"INDEX","name":"IDX_MPD_PI_MISSPELLING_STD_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_MISSPELLING_STD_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI_MISSPELLING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>STANDARD_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}