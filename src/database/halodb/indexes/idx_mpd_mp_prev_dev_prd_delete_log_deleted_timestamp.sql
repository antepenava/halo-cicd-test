create index halodb.idx_mpd_mp_prev_dev_prd_delete_log_deleted_timestamp on
    halodb.mpd_mp_prev_dev_prd_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"59edbbefb561b3b89955712ee2dd2661429929f0","type":"INDEX","name":"IDX_MPD_MP_PREV_DEV_PRD_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PREV_DEV_PRD_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PREV_DEV_PRD_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}