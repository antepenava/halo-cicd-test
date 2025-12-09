create index halodb.idx_mpd_mp_pp_mpd_st_mpd_pharm_form_id_fk on
    halodb.mpd_mp_pp (
        mpd_st_pharm_form_id
    );


-- sqlcl_snapshot {"hash":"b3b2bd21d49a47fcc6df30342e1d3acc284fbfbf","type":"INDEX","name":"IDX_MPD_MP_PP_MPD_ST_MPD_PHARM_FORM_ID_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PP_MPD_ST_MPD_PHARM_FORM_ID_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_ST_PHARM_FORM_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}