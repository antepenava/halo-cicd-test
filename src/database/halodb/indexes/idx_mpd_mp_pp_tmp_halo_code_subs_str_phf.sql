create index halodb.idx_mpd_mp_pp_tmp_halo_code_subs_str_phf on
    halodb.mpd_mp_pp (
        halo_code_subs_str_phf
    );


-- sqlcl_snapshot {"hash":"3fc04d62739bdff5a106ce3fdbd87481c3811f55","type":"INDEX","name":"IDX_MPD_MP_PP_TMP_HALO_CODE_SUBS_STR_PHF","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PP_TMP_HALO_CODE_SUBS_STR_PHF</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE_SUBS_STR_PHF</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}