create index halodb.idx_mpd_mp_pp_sci_code_subs_str on
    halodb.mpd_mp_pp ( sci_code_subs
                       || ';' || sci_code_str );


-- sqlcl_snapshot {"hash":"f25f4c97dcf44acbce29e0d3469920e1005f7f04","type":"INDEX","name":"IDX_MPD_MP_PP_SCI_CODE_SUBS_STR","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PP_SCI_CODE_SUBS_STR</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>\"SCI_CODE_SUBS\"||';'||\"SCI_CODE_STR\"</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}