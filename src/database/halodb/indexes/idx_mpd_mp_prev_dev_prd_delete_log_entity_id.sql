create index halodb.idx_mpd_mp_prev_dev_prd_delete_log_entity_id on
    halodb.mpd_mp_prev_dev_prd_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"04763a210c86f78eac1418fa824190f2b585197b","type":"INDEX","name":"IDX_MPD_MP_PREV_DEV_PRD_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PREV_DEV_PRD_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PREV_DEV_PRD_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}