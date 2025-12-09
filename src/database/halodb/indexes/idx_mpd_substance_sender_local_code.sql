create index halodb.idx_mpd_substance_sender_local_code on
    halodb.mpd_substance (
        sender_local_code
    );


-- sqlcl_snapshot {"hash":"66103a1df2873092474fce3d4d52faffe16f1ea7","type":"INDEX","name":"IDX_MPD_SUBSTANCE_SENDER_LOCAL_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_SENDER_LOCAL_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SENDER_LOCAL_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}