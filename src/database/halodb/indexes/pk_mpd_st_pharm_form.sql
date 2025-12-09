create unique index halodb.pk_mpd_st_pharm_form on
    halodb.mpd_st_pharm_form (
        mpd_st_pharm_form_id
    );


-- sqlcl_snapshot {"hash":"58eb990b925e277d7cc0136f309fb5190c13a4c8","type":"INDEX","name":"PK_MPD_ST_PHARM_FORM","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>PK_MPD_ST_PHARM_FORM</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_ST_PHARM_FORM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_ST_PHARM_FORM_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}