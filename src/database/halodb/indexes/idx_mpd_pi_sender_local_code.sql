create index halodb.idx_mpd_pi_sender_local_code on
    halodb.mpd_pi (
        sender_local_code
    );


-- sqlcl_snapshot {"hash":"4e97931dc70945d320e7aa534a1842898dd44797","type":"INDEX","name":"IDX_MPD_PI_SENDER_LOCAL_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_SENDER_LOCAL_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SENDER_LOCAL_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}