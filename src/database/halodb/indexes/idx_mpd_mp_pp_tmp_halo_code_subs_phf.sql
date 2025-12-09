create index halodb.idx_mpd_mp_pp_tmp_halo_code_subs_phf on
    halodb.mpd_mp_pp (
        halo_code_subs_phf
    );


-- sqlcl_snapshot {"hash":"c825556fe5e5ce0369f559bf95c67cc525467198","type":"INDEX","name":"IDX_MPD_MP_PP_TMP_HALO_CODE_SUBS_PHF","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PP_TMP_HALO_CODE_SUBS_PHF</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE_SUBS_PHF</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}