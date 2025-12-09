create index halodb.idx_mpd_mpd_sci_ing_grp_pi_id on
    halodb.mpd_sci_ing_grp (
        mpd_pi_id
    );


-- sqlcl_snapshot {"hash":"b6aa71c41ba12a7539918138b6af35eea144f333","type":"INDEX","name":"IDX_MPD_MPD_SCI_ING_GRP_PI_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MPD_SCI_ING_GRP_PI_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SCI_ING_GRP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_PI_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}