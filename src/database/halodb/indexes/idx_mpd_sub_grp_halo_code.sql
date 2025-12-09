create index halodb.idx_mpd_sub_grp_halo_code on
    halodb.mpd_substance_group (
        halo_code
    );


-- sqlcl_snapshot {"hash":"f0f00f2af895e5643d6d4e19236016eef5caafd7","type":"INDEX","name":"IDX_MPD_SUB_GRP_HALO_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUB_GRP_HALO_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_GROUP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}