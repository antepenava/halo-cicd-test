create index halodb.idx_mpd_mp_pharm_form_part_u on
    halodb.mpd_mp (
        pharm_form_part
    );


-- sqlcl_snapshot {"hash":"ae8c0e594d27b97f2be0618bc9f5b7d04e06676d","type":"INDEX","name":"IDX_MPD_MP_PHARM_FORM_PART_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PHARM_FORM_PART_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PHARM_FORM_PART</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}