create index halodb.idx_mpd_mp_pp_phpid_entity_id on
    halodb.mpd_mp_pp_phpid (
        entity_id
    );


-- sqlcl_snapshot {"hash":"35138ef708abbb484f61586056843526d06feffd","type":"INDEX","name":"IDX_MPD_MP_PP_PHPID_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PP_PHPID_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP_PHPID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}