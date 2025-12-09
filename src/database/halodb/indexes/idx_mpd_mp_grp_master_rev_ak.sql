create unique index halodb.idx_mpd_mp_grp_master_rev_ak on
    halodb.mpd_mp_group (
        master_id,
        revision
    );


-- sqlcl_snapshot {"hash":"fbcb7c82a9de004bb4ffb6c973ef7300b1a97ec4","type":"INDEX","name":"IDX_MPD_MP_GRP_MASTER_REV_AK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_GRP_MASTER_REV_AK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_GROUP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}