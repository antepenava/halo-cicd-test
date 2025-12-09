create unique index halodb.pk_mpd_mp_pp_roa on
    halodb.mpd_mp_pp_roa (
        mpd_mp_pp_roa_id
    );


-- sqlcl_snapshot {"hash":"99664499fa9041a59afd74af15b672f8148cda3e","type":"INDEX","name":"PK_MPD_MP_PP_ROA","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>PK_MPD_MP_PP_ROA</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP_ROA</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_MP_PP_ROA_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}