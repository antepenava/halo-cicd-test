create index halodb.idx_mpd_mp_pp_slc on
    halodb.mpd_mp_pp (
        sender_local_code
    );


-- sqlcl_snapshot {"hash":"ed4bca06826e7cd5cce9e2efbde3dc91422a5cef","type":"INDEX","name":"IDX_MPD_MP_PP_SLC","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PP_SLC</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SENDER_LOCAL_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}