create index halodb.idx_mpd_mp_prev_dev_prd_mpd_mp_id_fk on
    halodb.mpd_mp_prev_dev_prd (
        mpd_mp_id
    );


-- sqlcl_snapshot {"hash":"c80862c8a43bc434424525c75baa3e7a98ba26ca","type":"INDEX","name":"IDX_MPD_MP_PREV_DEV_PRD_MPD_MP_ID_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PREV_DEV_PRD_MPD_MP_ID_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PREV_DEV_PRD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_MP_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}