create index halodb.idx_mpd_sp_link_pi_mpd_sp_id on
    halodb.mpd_sp_link_pi (
        mpd_sp_id
    );


-- sqlcl_snapshot {"hash":"588e933406a9cc27b22276d00e98942985fdf632","type":"INDEX","name":"IDX_MPD_SP_LINK_PI_MPD_SP_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_LINK_PI_MPD_SP_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP_LINK_PI</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_SP_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}