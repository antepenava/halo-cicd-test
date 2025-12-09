create index halodb.idx_mpd_sp_sci_ing_grp_id on
    halodb.mpd_sp (
        mpd_sci_ing_grp_id
    );


-- sqlcl_snapshot {"hash":"0f68a8a027e367b45771563de3f310d19d81caec","type":"INDEX","name":"IDX_MPD_SP_SCI_ING_GRP_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_SCI_ING_GRP_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_SCI_ING_GRP_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}