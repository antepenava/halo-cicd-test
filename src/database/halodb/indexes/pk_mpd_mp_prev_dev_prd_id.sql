create unique index halodb.pk_mpd_mp_prev_dev_prd_id on
    halodb.mpd_mp_prev_dev_prd (
        mpd_mp_prev_dev_prd_id
    );


-- sqlcl_snapshot {"hash":"cb4550d15d30a22aaf669e6083c2febad2758c6b","type":"INDEX","name":"PK_MPD_MP_PREV_DEV_PRD_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>PK_MPD_MP_PREV_DEV_PRD_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PREV_DEV_PRD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_MP_PREV_DEV_PRD_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}