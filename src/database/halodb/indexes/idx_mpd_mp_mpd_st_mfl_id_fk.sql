create index halodb.idx_mpd_mp_mpd_st_mfl_id_fk on
    halodb.mpd_mp (
        mpd_st_mfl_id
    );


-- sqlcl_snapshot {"hash":"814c770dae198b9f76e3dbab1ecb11e06935eba5","type":"INDEX","name":"IDX_MPD_MP_MPD_ST_MFL_ID_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_MPD_ST_MFL_ID_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_ST_MFL_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}