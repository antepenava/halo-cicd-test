create index halodb.idx_mpd_st_pharm_form_parent_st_pharm_form_id on
    halodb.mpd_st_pharm_form (
        parent_st_pharm_form_id
    );


-- sqlcl_snapshot {"hash":"b8f2b354f88062b9715e155e713bc6ae70774bc7","type":"INDEX","name":"IDX_MPD_ST_PHARM_FORM_PARENT_ST_PHARM_FORM_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_ST_PHARM_FORM_PARENT_ST_PHARM_FORM_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_ST_PHARM_FORM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PARENT_ST_PHARM_FORM_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}