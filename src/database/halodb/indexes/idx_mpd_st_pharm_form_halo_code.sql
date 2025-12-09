create index halodb.idx_mpd_st_pharm_form_halo_code on
    halodb.mpd_st_pharm_form (
        halo_code
    );


-- sqlcl_snapshot {"hash":"fd7cad883470f972e55b50c9979f6ef289c97665","type":"INDEX","name":"IDX_MPD_ST_PHARM_FORM_HALO_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_ST_PHARM_FORM_HALO_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_ST_PHARM_FORM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}