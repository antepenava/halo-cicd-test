create index halodb.idx_mpd_sub_grp_type_id on
    halodb.mpd_substance_group (
        substance_group_type_id
    );


-- sqlcl_snapshot {"hash":"f780dbbb9aec71c0d9ca270ffa06261eb2b2ce17","type":"INDEX","name":"IDX_MPD_SUB_GRP_TYPE_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUB_GRP_TYPE_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_GROUP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SUBSTANCE_GROUP_TYPE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}