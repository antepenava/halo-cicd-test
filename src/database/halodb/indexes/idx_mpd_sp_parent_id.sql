create index halodb.idx_mpd_sp_parent_id on
    halodb.mpd_sp (
        mpd_sp_parent_id
    );


-- sqlcl_snapshot {"hash":"484d93c864b3b8e74a232aaa432bc2cd9a260fe7","type":"INDEX","name":"IDX_MPD_SP_PARENT_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_PARENT_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_SP_PARENT_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}