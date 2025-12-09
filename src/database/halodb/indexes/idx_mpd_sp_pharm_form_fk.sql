create index halodb.idx_mpd_sp_pharm_form_fk on
    halodb.mpd_sp (
        mpd_st_pharm_form_id
    );


-- sqlcl_snapshot {"hash":"3fd122f1a69786b09ac2095605f8081d0482e1d4","type":"INDEX","name":"IDX_MPD_SP_PHARM_FORM_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_PHARM_FORM_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_ST_PHARM_FORM_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}