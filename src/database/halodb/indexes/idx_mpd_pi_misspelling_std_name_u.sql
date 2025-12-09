create index halodb.idx_mpd_pi_misspelling_std_name_u on
    halodb.mpd_pi_misspelling ( upper(standard_name) );


-- sqlcl_snapshot {"hash":"7cb25653151d1f2c98e1f29539fc39cb10ce7ac9","type":"INDEX","name":"IDX_MPD_PI_MISSPELLING_STD_NAME_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_MISSPELLING_STD_NAME_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI_MISSPELLING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"STANDARD_NAME\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}