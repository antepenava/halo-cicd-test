create index halodb.idx_mpd_mp_pp_tmp_subs_str_phf_sp_id on
    halodb.mpd_mp_pp (
        mpd_sp_subs_str_phf_sp_id
    );


-- sqlcl_snapshot {"hash":"c65b1694f5a41c9648c166c71d93bde216b16af0","type":"INDEX","name":"IDX_MPD_MP_PP_TMP_SUBS_STR_PHF_SP_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PP_TMP_SUBS_STR_PHF_SP_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_SP_SUBS_STR_PHF_SP_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}