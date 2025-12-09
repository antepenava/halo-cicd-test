create index halodb.idx_map_icsr_substance_term_mpd_pi_id on
    halodb.map_icsr_substance_term (
        mpd_substance_id
    );


-- sqlcl_snapshot {"hash":"e9972be1ab6ee37ecbada060a5138adf028f1296","type":"INDEX","name":"IDX_MAP_ICSR_SUBSTANCE_TERM_MPD_PI_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MAP_ICSR_SUBSTANCE_TERM_MPD_PI_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MAP_ICSR_SUBSTANCE_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_SUBSTANCE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}