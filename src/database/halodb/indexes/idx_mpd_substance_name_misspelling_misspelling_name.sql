create index halodb.idx_mpd_substance_name_misspelling_misspelling_name on
    halodb.mpd_substance_name_misspelling (
        misspelling_name
    );


-- sqlcl_snapshot {"hash":"56f1ad8d0435fb785ad4d5cf9484f7a037d53df7","type":"INDEX","name":"IDX_MPD_SUBSTANCE_NAME_MISSPELLING_MISSPELLING_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_NAME_MISSPELLING_MISSPELLING_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_NAME_MISSPELLING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MISSPELLING_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}