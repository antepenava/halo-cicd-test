create index halodb.idx_mpd_mp_pp_tmp_sci_code_str on
    halodb.mpd_mp_pp (
        sci_code_str
    );


-- sqlcl_snapshot {"hash":"99c14df4065de541295aa86a49e624a7f1118b45","type":"INDEX","name":"IDX_MPD_MP_PP_TMP_SCI_CODE_STR","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PP_TMP_SCI_CODE_STR</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SCI_CODE_STR</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}