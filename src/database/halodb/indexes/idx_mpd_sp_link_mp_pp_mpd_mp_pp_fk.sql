create index halodb.idx_mpd_sp_link_mp_pp_mpd_mp_pp_fk on
    halodb.mpd_sp_link_mp_pp (
        mpd_mp_pp_id
    );


-- sqlcl_snapshot {"hash":"52a462c1cdef6866d83d95bdef6043e6711a7848","type":"INDEX","name":"IDX_MPD_SP_LINK_MP_PP_MPD_MP_PP_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_LINK_MP_PP_MPD_MP_PP_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP_LINK_MP_PP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_MP_PP_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}