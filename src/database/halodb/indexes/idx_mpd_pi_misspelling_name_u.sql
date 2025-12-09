create index halodb.idx_mpd_pi_misspelling_name_u on
    halodb.mpd_pi_misspelling ( upper(misspelling_name) );


-- sqlcl_snapshot {"hash":"1e9264f34aa5023d3f7264af831c524141b9bff4","type":"INDEX","name":"IDX_MPD_PI_MISSPELLING_NAME_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_MISSPELLING_NAME_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI_MISSPELLING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"MISSPELLING_NAME\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}