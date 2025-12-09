create index halodb.idx_mpd_sp_subs_sp_fk on
    halodb.mpd_sp (
        mpd_sp_subs_sp_id
    );


-- sqlcl_snapshot {"hash":"a88d6181378edcfba662302878eee3391c62bc9d","type":"INDEX","name":"IDX_MPD_SP_SUBS_SP_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_SUBS_SP_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_SP_SUBS_SP_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}