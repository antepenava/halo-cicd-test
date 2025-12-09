create index halodb.idx_mpd_mp_pp_count_ing on
    halodb.mpd_mp_pp (
        count_ing
    );


-- sqlcl_snapshot {"hash":"15e43dd212d79ca1b7e0b23f010fee94051dd23e","type":"INDEX","name":"IDX_MPD_MP_PP_COUNT_ING","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PP_COUNT_ING</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>COUNT_ING</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}