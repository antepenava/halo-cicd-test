create index halodb.idx_mpd_mp_prev_dev_prd_slc on
    halodb.mpd_mp_prev_dev_prd (
        sender_local_code
    );


-- sqlcl_snapshot {"hash":"a1aac5b919631a794eabc1038997319f7a14d16c","type":"INDEX","name":"IDX_MPD_MP_PREV_DEV_PRD_SLC","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PREV_DEV_PRD_SLC</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PREV_DEV_PRD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SENDER_LOCAL_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}