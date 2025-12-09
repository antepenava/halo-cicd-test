create index halodb.idx_mpd_sub_grp_sub_substance_id on
    halodb.mpd_substance_group_substance (
        mpd_substance_id
    );


-- sqlcl_snapshot {"hash":"4b438eaa2b1b0e2f50c51b1f9af30ddbc5d8adc2","type":"INDEX","name":"IDX_MPD_SUB_GRP_SUB_SUBSTANCE_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUB_GRP_SUB_SUBSTANCE_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_GROUP_SUBSTANCE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_SUBSTANCE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}