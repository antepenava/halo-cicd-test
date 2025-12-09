create index halodb.idx_mpd_substance_name_misspelling_standard_name_u on
    halodb.mpd_substance_name_misspelling ( upper(standard_name) );


-- sqlcl_snapshot {"hash":"f598b5e45d6ee850de7be45a56aa2d0c3fba5e3d","type":"INDEX","name":"IDX_MPD_SUBSTANCE_NAME_MISSPELLING_STANDARD_NAME_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_NAME_MISSPELLING_STANDARD_NAME_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_NAME_MISSPELLING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"STANDARD_NAME\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}