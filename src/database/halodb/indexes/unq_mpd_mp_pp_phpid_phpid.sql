create unique index halodb.unq_mpd_mp_pp_phpid_phpid on
    halodb.mpd_mp_pp_phpid (
        mpd_mp_pp_id,
        public_phpid,
        mpd_st_source_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"bab67d3514eedea5b0eea8eeb17c16cdcd5482a1","type":"INDEX","name":"UNQ_MPD_MP_PP_PHPID_PHPID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>UNQ_MPD_MP_PP_PHPID_PHPID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP_PHPID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_MP_PP_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>PUBLIC_PHPID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MPD_ST_SOURCE_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}