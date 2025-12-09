create index halodb.idx_mpd_st_pharm_form_mpd_st_source_id on
    halodb.mpd_st_pharm_form (
        mpd_st_source_id
    );


-- sqlcl_snapshot {"hash":"3ae13e80aefc9c9481b25840c628e05350fff39c","type":"INDEX","name":"IDX_MPD_ST_PHARM_FORM_MPD_ST_SOURCE_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_ST_PHARM_FORM_MPD_ST_SOURCE_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_ST_PHARM_FORM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_ST_SOURCE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}