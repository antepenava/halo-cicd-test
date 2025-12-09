create index halodb.idx_mpd_mp_pp_id_ing_shc on
    halodb.mpd_mp_pp_ing (
        mpd_mp_pp_id,
        halo_code_substance
    );


-- sqlcl_snapshot {"hash":"3aa7ab9a4130dfff5757ad268602a91285483d5e","type":"INDEX","name":"IDX_MPD_MP_PP_ID_ING_SHC","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PP_ID_ING_SHC</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP_ING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_MP_PP_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE_SUBSTANCE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}