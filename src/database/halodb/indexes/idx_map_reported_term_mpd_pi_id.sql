create index halodb.idx_map_reported_term_mpd_pi_id on
    halodb.map_reported_term (
        mpd_pi_id
    );


-- sqlcl_snapshot {"hash":"78c0a9d426852dfcbcf74c0ca519f527d9b07700","type":"INDEX","name":"IDX_MAP_REPORTED_TERM_MPD_PI_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MAP_REPORTED_TERM_MPD_PI_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MAP_REPORTED_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_PI_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}