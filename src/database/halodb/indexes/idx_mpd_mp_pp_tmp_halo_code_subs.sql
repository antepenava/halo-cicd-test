create index halodb.idx_mpd_mp_pp_tmp_halo_code_subs on
    halodb.mpd_mp_pp (
        halo_code_subs
    );


-- sqlcl_snapshot {"hash":"ed3c62a01946c3c86e8ff66d810102c99e1b3ad5","type":"INDEX","name":"IDX_MPD_MP_PP_TMP_HALO_CODE_SUBS","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PP_TMP_HALO_CODE_SUBS</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE_SUBS</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}