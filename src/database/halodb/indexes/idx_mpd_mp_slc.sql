create index halodb.idx_mpd_mp_slc on
    halodb.mpd_mp (
        sender_local_code
    );


-- sqlcl_snapshot {"hash":"683766c8ed634eee3ad6c09871cf6e6ab73da374","type":"INDEX","name":"IDX_MPD_MP_SLC","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_SLC</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SENDER_LOCAL_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}