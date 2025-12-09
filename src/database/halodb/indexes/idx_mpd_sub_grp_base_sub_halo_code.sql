create index halodb.idx_mpd_sub_grp_base_sub_halo_code on
    halodb.mpd_substance_group (
        base_substance_halo_code
    );


-- sqlcl_snapshot {"hash":"cae5a750abcc2da7a4659fa950265e1ac8ab3e71","type":"INDEX","name":"IDX_MPD_SUB_GRP_BASE_SUB_HALO_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUB_GRP_BASE_SUB_HALO_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_GROUP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>BASE_SUBSTANCE_HALO_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}