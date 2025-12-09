create index halodb.idx_mpd_sp_sender_local_code on
    halodb.mpd_sp (
        sender_local_code
    );


-- sqlcl_snapshot {"hash":"d11347254e9ce7e0cfa05469828a3cc5e888cbfe","type":"INDEX","name":"IDX_MPD_SP_SENDER_LOCAL_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_SENDER_LOCAL_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SENDER_LOCAL_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}