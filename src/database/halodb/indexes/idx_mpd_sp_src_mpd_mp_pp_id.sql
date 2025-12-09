create index halodb.idx_mpd_sp_src_mpd_mp_pp_id on
    halodb.mpd_sp (
        sp_src_mpd_mp_pp_id
    );


-- sqlcl_snapshot {"hash":"a85d9e978211cfa777c3a7f0cae31acbbde9478d","type":"INDEX","name":"IDX_MPD_SP_SRC_MPD_MP_PP_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_SRC_MPD_MP_PP_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SP_SRC_MPD_MP_PP_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}