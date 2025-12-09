create index halodb.idx_mpd_mp_pp_tmp_sci_code_halo_code_pharm_form on
    halodb.mpd_mp_pp (
        halo_code_pharm_form
    );


-- sqlcl_snapshot {"hash":"0eb18f8c4a0f527268784b414aafe31cad2b23b8","type":"INDEX","name":"IDX_MPD_MP_PP_TMP_SCI_CODE_HALO_CODE_PHARM_FORM","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PP_TMP_SCI_CODE_HALO_CODE_PHARM_FORM</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE_PHARM_FORM</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}