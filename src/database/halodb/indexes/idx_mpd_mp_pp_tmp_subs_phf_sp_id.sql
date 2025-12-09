create index halodb.idx_mpd_mp_pp_tmp_subs_phf_sp_id on
    halodb.mpd_mp_pp (
        mpd_sp_subs_phf_sp_id
    );


-- sqlcl_snapshot {"hash":"8028b717ce95df0cd87b8e13c9ba9fc976bf0530","type":"INDEX","name":"IDX_MPD_MP_PP_TMP_SUBS_PHF_SP_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PP_TMP_SUBS_PHF_SP_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_SP_SUBS_PHF_SP_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}