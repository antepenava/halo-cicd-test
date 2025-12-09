create index halodb.idx_mpd_substance_name_misspelling_standard_name on
    halodb.mpd_substance_name_misspelling (
        standard_name
    );


-- sqlcl_snapshot {"hash":"b502c0df564ec560e01f5b5e1b7fab6737e7a6e7","type":"INDEX","name":"IDX_MPD_SUBSTANCE_NAME_MISSPELLING_STANDARD_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_NAME_MISSPELLING_STANDARD_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_NAME_MISSPELLING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>STANDARD_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}