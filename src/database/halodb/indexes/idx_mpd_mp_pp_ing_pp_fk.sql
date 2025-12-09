create index halodb.idx_mpd_mp_pp_ing_pp_fk on
    halodb.mpd_mp_pp_ing (
        mpd_mp_pp_id
    );


-- sqlcl_snapshot {"hash":"c4ce53b999f3af571ccc532eb0b261ee02f81f99","type":"INDEX","name":"IDX_MPD_MP_PP_ING_PP_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PP_ING_PP_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP_ING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_MP_PP_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}