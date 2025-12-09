create index halodb.idx_mpd_mp_pp_ing_mpd_substance_fk on
    halodb.mpd_mp_pp_ing (
        mpd_substance_id
    );


-- sqlcl_snapshot {"hash":"cfc9a78dc4371a1f0d0513c0ba9d1600a950e033","type":"INDEX","name":"IDX_MPD_MP_PP_ING_MPD_SUBSTANCE_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PP_ING_MPD_SUBSTANCE_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP_ING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_SUBSTANCE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}