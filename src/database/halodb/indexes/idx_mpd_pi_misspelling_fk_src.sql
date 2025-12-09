create index halodb.idx_mpd_pi_misspelling_fk_src on
    halodb.mpd_pi_misspelling (
        mpd_st_source_id
    );


-- sqlcl_snapshot {"hash":"87b5afa89ff5098412f228aed0b4bc73b4c4bf45","type":"INDEX","name":"IDX_MPD_PI_MISSPELLING_FK_SRC","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_MISSPELLING_FK_SRC</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI_MISSPELLING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_ST_SOURCE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}