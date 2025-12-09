create index halodb.idx_mpd_mp_pp_phpid_delete_log_entity_id on
    halodb.mpd_mp_pp_phpid_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"183be2db6bd7e225b1653460c2294834bedc17d2","type":"INDEX","name":"IDX_MPD_MP_PP_PHPID_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PP_PHPID_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP_PHPID_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}