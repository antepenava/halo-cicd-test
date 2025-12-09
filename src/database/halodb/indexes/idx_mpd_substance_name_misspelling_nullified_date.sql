create index halodb.idx_mpd_substance_name_misspelling_nullified_date on
    halodb.mpd_substance_name_misspelling (
        nullified_date
    );


-- sqlcl_snapshot {"hash":"0061eed93600c6f5419178fda2cdb4a0ccf60156","type":"INDEX","name":"IDX_MPD_SUBSTANCE_NAME_MISSPELLING_NULLIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_NAME_MISSPELLING_NULLIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_NAME_MISSPELLING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>NULLIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}