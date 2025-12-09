create index halodb.idx_mpd_mp_pp_mpd_mp_id_fk on
    halodb.mpd_mp_pp (
        mpd_mp_id
    );


-- sqlcl_snapshot {"hash":"211e2d8a2ee303ab34fe33edd73a7359eb4c5550","type":"INDEX","name":"IDX_MPD_MP_PP_MPD_MP_ID_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PP_MPD_MP_ID_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_MP_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}