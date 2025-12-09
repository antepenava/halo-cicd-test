create index halodb.idx_mpd_mp_prev_dev_prd_entity_id on
    halodb.mpd_mp_prev_dev_prd (
        entity_id
    );


-- sqlcl_snapshot {"hash":"f0fc821276c56158c7b7a1241eacfc616cc9d51e","type":"INDEX","name":"IDX_MPD_MP_PREV_DEV_PRD_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PREV_DEV_PRD_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PREV_DEV_PRD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}