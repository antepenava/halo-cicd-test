create index halodb.idx_mpd_sp_link_mp_pp_halo_code_pp on
    halodb.mpd_sp_link_mp_pp (
        halo_code_pp
    );


-- sqlcl_snapshot {"hash":"ed9820d1f917cbba5e602c3fdcecb5106f809df3","type":"INDEX","name":"IDX_MPD_SP_LINK_MP_PP_HALO_CODE_PP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_LINK_MP_PP_HALO_CODE_PP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP_LINK_MP_PP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE_PP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}