create index halodb.idx_mpd_sp_link_mp_pp_delete_log_entity_id on
    halodb.mpd_sp_link_mp_pp_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"df7b8c64f019a9817f36b62ba662d2d35ed0a2c4","type":"INDEX","name":"IDX_MPD_SP_LINK_MP_PP_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_LINK_MP_PP_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP_LINK_MP_PP_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}