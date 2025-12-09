create unique index halodb.unq_mpd_mp_prev_dev_prd_id on
    halodb.mpd_mp_prev_dev_prd (
        mpd_mp_id,
        other_mpdid,
        entity_id
    );


-- sqlcl_snapshot {"hash":"1d491b27a93e2f9c651591ba387b92df5be6d09e","type":"INDEX","name":"UNQ_MPD_MP_PREV_DEV_PRD_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>UNQ_MPD_MP_PREV_DEV_PRD_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PREV_DEV_PRD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_MP_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>OTHER_MPDID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}